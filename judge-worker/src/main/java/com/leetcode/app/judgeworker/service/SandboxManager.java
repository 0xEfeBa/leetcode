package com.leetcode.app.judgeworker.service;

import com.github.dockerjava.api.DockerClient;
import com.github.dockerjava.api.async.ResultCallback;
import com.github.dockerjava.api.command.CreateContainerResponse;
import com.github.dockerjava.api.command.ExecCreateCmdResponse;
import com.github.dockerjava.api.model.Frame;
import com.github.dockerjava.api.model.HostConfig;
import com.github.dockerjava.core.DockerClientBuilder;
import com.github.dockerjava.core.DefaultDockerClientConfig;
import com.github.dockerjava.core.DockerClientConfig;
import com.github.dockerjava.core.DockerClientImpl;
import com.github.dockerjava.httpclient5.ApacheDockerHttpClient;
import com.github.dockerjava.transport.DockerHttpClient;
import java.time.Duration;
import com.github.dockerjava.core.command.ExecStartResultCallback;
import org.springframework.stereotype.Component;

import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.apache.commons.compress.archivers.tar.TarArchiveEntry;
import org.apache.commons.compress.archivers.tar.TarArchiveOutputStream;

@Component
public class SandboxManager {

    private final DockerClient dockerClient;
    private final Map<String, LanguageConfig> languageConfigs;

    private record LanguageConfig(String image, String solutionFileName, String driverFileName, String[] compileCmd, String[] executionCmd) {}

    public SandboxManager() {
        DockerClientConfig config = DefaultDockerClientConfig.createDefaultConfigBuilder().build();

        DockerHttpClient httpClient = new ApacheDockerHttpClient.Builder()
                .dockerHost(config.getDockerHost())
                .sslConfig(config.getSSLConfig())
                .maxConnections(100)
                .connectionTimeout(Duration.ofSeconds(30))
                .responseTimeout(Duration.ofSeconds(45))
                .build();

        this.dockerClient = DockerClientImpl.getInstance(config, httpClient);
        this.languageConfigs = new HashMap<>();
        this.languageConfigs.put("JAVA", new LanguageConfig(
                "openjdk:17-slim",
                "Solution.java",
                "Main.java",
                new String[]{"javac", "Main.java"},
                new String[]{"java", "Main"}
        ));
        this.languageConfigs.put("PYTHON", new LanguageConfig(
                "python:3.10-slim",
                "solution.py",
                "main.py",
                null, // No compilation step for Python
                new String[]{"python", "main.py"}
        ));
        this.languageConfigs.put("CSHARP", new LanguageConfig(
                "mcr.microsoft.com/dotnet/sdk:8.0",
                "Solution.cs",
                "Program.cs",
                new String[]{"dotnet", "build"},
                new String[]{"dotnet", "run"}
        ));
        this.languageConfigs.put("JAVASCRIPT", new LanguageConfig(
                "node:18-slim",
                "solution.js",
                "main.js",
                null,
                new String[]{"node", "main.js"}
        ));
    }

    public ExecutionResult execute(String solutionCode, String language, String mainCode, String input) {
        LanguageConfig config = languageConfigs.get(language.toUpperCase());
        if (config == null) {
            throw new UnsupportedOperationException("Language not supported: " + language);
        }

        HostConfig hostConfig = new HostConfig()
                .withMemory(256 * 1024 * 1024L) // 256MB RAM
                .withCpuCount(1L);

        CreateContainerResponse container = dockerClient.createContainerCmd(config.image())
                .withHostConfig(hostConfig)
                .withNetworkDisabled(true)
                .withTty(true)
                .withWorkingDir("/app")
                .exec();

        String containerId = container.getId();
        long startTime = System.nanoTime();
        Path tempDir = null;

        try {
            tempDir = Files.createTempDirectory("judgeworker-");

            if ("CSHARP".equalsIgnoreCase(language)) {
                File csprojFile = new File(tempDir.toFile(), "project.csproj");
                try (FileOutputStream fos = new FileOutputStream(csprojFile)) {
                    String csprojContent = "<Project Sdk=\"Microsoft.NET.Sdk\">\n" +
                                           "  <PropertyGroup>\n" +
                                           "    <OutputType>Exe</OutputType>\n" +
                                           "    <TargetFramework>net8.0</TargetFramework>\n" +
                                           "    <ImplicitUsings>enable</ImplicitUsings>\n" +
                                           "    <Nullable>enable</Nullable>\n" +
                                           "  </PropertyGroup>\n" +
                                           "</Project>";
                    fos.write(csprojContent.getBytes());
                }
            }

            if ("JAVASCRIPT".equalsIgnoreCase(language)) {
                 File mainFile = new File(tempDir.toFile(), config.driverFileName());
                 try (FileOutputStream fos = new FileOutputStream(mainFile)) {
                    fos.write(solutionCode.getBytes());
                    fos.write("\n".getBytes());
                    fos.write(mainCode.getBytes());
                 }
            } else {
                // Write solution file
                File solutionFile = new File(tempDir.toFile(), config.solutionFileName());
                try (FileOutputStream fos = new FileOutputStream(solutionFile)) {
                    fos.write(solutionCode.getBytes());
                }

                // Write driver file
                File mainFile = new File(tempDir.toFile(), config.driverFileName());
                try (FileOutputStream fos = new FileOutputStream(mainFile)) {
                    fos.write(mainCode.getBytes());
                }
            }


            // Write input.txt
            File inputFile = new File(tempDir.toFile(), "input.txt");
            try (FileOutputStream fos = new FileOutputStream(inputFile)) {
                fos.write(input.getBytes());
            }

            File tarArchive = createTarArchive(tempDir);
            dockerClient.copyArchiveToContainerCmd(containerId)
                    .withTarInputStream(new FileInputStream(tarArchive))
                    .withRemotePath("/app")
                    .exec();

            dockerClient.startContainerCmd(containerId).exec();

            // Compile if necessary
            if (config.compileCmd() != null) {
                ExecutionResult compileResult = runCommandInContainer(containerId, config.compileCmd(), 10); // Increased timeout for dotnet build
                if (compileResult.getExitCode() != 0) {
                    return compileResult;
                }
            }

            // Execute
            return runCommandInContainer(containerId, config.executionCmd(), 2);

        } catch (Exception e) {
            return ExecutionResult.builder().exitCode(1).stderr("An internal error occurred: " + e.getMessage()).build();
        } finally {
            long endTime = System.nanoTime();
            System.out.println("Total time including cleanup: " + TimeUnit.NANOSECONDS.toMillis(endTime - startTime) + " ms");
            dockerClient.removeContainerCmd(containerId).withForce(true).exec();
            if (tempDir != null) {
                try {
                    Files.walk(tempDir)
                            .map(Path::toFile)
                            .forEach(File::delete);
                    Files.delete(tempDir);
                } catch (IOException e) {
                    System.err.println("Failed to delete temporary directory: " + tempDir);
                }
            }
        }
    }

    private File createTarArchive(Path sourceDir) throws IOException {
        File tarFile = Files.createTempFile(sourceDir.getParent(), "archive", ".tar").toFile();
        try (TarArchiveOutputStream tos = new TarArchiveOutputStream(new BufferedOutputStream(new FileOutputStream(tarFile)))) {
            File[] files = sourceDir.toFile().listFiles();
            if (files != null) {
                for (File file : files) {
                    TarArchiveEntry entry = new TarArchiveEntry(file, file.getName());
                    entry.setSize(file.length());
                    tos.putArchiveEntry(entry);
                    try (FileInputStream fis = new FileInputStream(file)) {
                        byte[] buffer = new byte[1024];
                        int len;
                        while ((len = fis.read(buffer)) > 0) {
                            tos.write(buffer, 0, len);
                        }
                    }
                    tos.closeArchiveEntry();
                }
            }
        }
        return tarFile;
    }

    private ExecutionResult runCommandInContainer(String containerId, String[] cmd, int timeoutSeconds) throws InterruptedException {
        ExecCreateCmdResponse execCreateCmdResponse = dockerClient.execCreateCmd(containerId)
                .withAttachStdout(true)
                .withAttachStderr(true)
                .withCmd(cmd)
                .exec();

        ByteArrayOutputStream stdout = new ByteArrayOutputStream();
        ByteArrayOutputStream stderr = new ByteArrayOutputStream();

        boolean completed = dockerClient.execStartCmd(execCreateCmdResponse.getId())
                .exec(new ExecStartResultCallback(stdout, stderr))
                .awaitCompletion(timeoutSeconds, TimeUnit.SECONDS);

        if (!completed) {
            return ExecutionResult.builder().timedOut(true).exitCode(137).stderr("Time Limit Exceeded").build();
        }

        int exitCode = dockerClient.inspectExecCmd(execCreateCmdResponse.getId()).exec().getExitCodeLong().intValue();

        return ExecutionResult.builder()
                .stdout(stdout.toString())
                .stderr(stderr.toString())
                .exitCode(exitCode)
                .timedOut(false)
                .build();
    }
}
