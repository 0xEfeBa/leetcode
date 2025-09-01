package com.leetcode.app.judgeworker.service;

import com.leetcode.app.judgeworker.client.ProblemServiceClient;
import com.leetcode.app.judgeworker.dto.KafkaResultMessage;
import com.leetcode.app.judgeworker.dto.KafkaSubmissionMessageDto;
import com.leetcode.app.judgeworker.dto.ProblemDetailDto;
import com.leetcode.app.judgeworker.dto.TestCaseDto;
import com.leetcode.app.judgeworker.entity.Status;
import com.leetcode.app.judgeworker.entity.Submission;
import com.leetcode.app.judgeworker.repository.SubmissionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.NoSuchElementException;

@Service
@RequiredArgsConstructor
@Slf4j
public class JudgeService {

    private final SandboxManager sandboxManager;
    private final SubmissionRepository submissionRepository;
    private final ProblemServiceClient problemServiceClient;
    private final KafkaTemplate<String, Object> kafkaTemplate;

    @Transactional
    public void processEvaluation(KafkaSubmissionMessageDto message) {
        log.info("Starting evaluation for submission ID: {}", message.getSubmissionId());

        try {
            Submission submission = submissionRepository.findById(message.getSubmissionId())
                    .orElseThrow(() -> new NoSuchElementException("Submission not found with ID: " + message.getSubmissionId()));

            submission.setStatus(Status.RUNNING);
            submissionRepository.save(submission);

            log.info("Fetching problem details for problem ID: {}", message.getProblemId());
            ProblemDetailDto problemDetails = problemServiceClient.getProblemById(message.getProblemId());

            String userCodeTemplate = "";
            String driverCodeTemplate = "";
            String language = message.getLanguage().toUpperCase();

            switch (language) {
                case "JAVA":
                    userCodeTemplate = problemDetails.getUserCodeTemplate();
                    driverCodeTemplate = problemDetails.getDriverCodeTemplate();
                    break;
                case "PYTHON":
                    userCodeTemplate = problemDetails.getUserCodeTemplatePython();
                    driverCodeTemplate = problemDetails.getDriverCodeTemplatePython();
                    break;
                case "CSHARP":
                    userCodeTemplate = problemDetails.getUserCodeTemplateCsharp();
                    driverCodeTemplate = problemDetails.getDriverCodeTemplateCsharp();
                    break;
                case "JAVASCRIPT":
                    userCodeTemplate = problemDetails.getUserCodeTemplateJavascript();
                    driverCodeTemplate = problemDetails.getDriverCodeTemplateJavascript();
                    break;
                default:
                    throw new UnsupportedOperationException("Language not supported: " + language);
            }


            // Step 1: Wrap user code into the Solution.java template
            String fullSolutionCode = userCodeTemplate
                    .replace("{{USER_CODE_PLACEHOLDER}}", message.getCode());

            // Step 2: Get the driver code (Main.java)
            String driverCode = driverCodeTemplate;

            Status finalStatus = Status.ACCEPTED;
            long maxTime = 0;
            long maxMemory = 0;

            for (TestCaseDto testCase : problemDetails.getTestCases()) {
                // Pass both solution code and driver code to SandboxManager
                ExecutionResult result = sandboxManager.execute(
                        fullSolutionCode,
                        message.getLanguage(),
                        driverCode,
                        testCase.getInput()
                );

                maxTime = Math.max(maxTime, result.getExecutionTimeMs());
                maxMemory = Math.max(maxMemory, result.getMemoryUsedMb());

                if (result.isTimedOut()) {
                    finalStatus = Status.TIME_LIMIT_EXCEEDED;
                    break;
                }
                if (result.getExitCode() != 0) {
                    finalStatus = Status.RUNTIME_ERROR;
                    break;
                }
                // The Main.java (driver) will print the actual output. We compare it with expected.
                if (!result.getStdout().trim().equals(testCase.getExpectedOutput().trim())) {
                    finalStatus = Status.WRONG_ANSWER;
                    break;
                }
            }

            submission.setStatus(finalStatus);
            submission.setExecutionTime(maxTime);
            submission.setMemoryUsage(maxMemory);
            submissionRepository.save(submission);

            sendResultToKafka(submission.getId(), finalStatus, null, maxTime, maxMemory, message.getContestId(), message.getProblemId(), message.getUserId());

        } catch (Exception e) {
            log.error("Error during evaluation for submission ID: {}. Error: {}", message.getSubmissionId(), e.getMessage());
            sendResultToKafka(message.getSubmissionId(), Status.INTERNAL_ERROR, e.getMessage(), 0, 0, message.getContestId(), message.getProblemId(), message.getUserId());
        }
    }

    private void sendResultToKafka(Long submissionId, Status status, String error, long executionTime, long memoryUsage, Long contestId, Long problemId, Long userId) {
        KafkaResultMessage resultMessage = KafkaResultMessage.builder()
                .submissionId(submissionId)
                .status(status)
                .error(error)
                .executionTimeMs(executionTime)
                .memoryUsedMb(memoryUsage)
                .contestId(contestId)
                .problemId(problemId)
                .userId(userId)
                .build();
        kafkaTemplate.send("submission.results.topic", resultMessage);
        log.info("Sent evaluation result for submission ID: {} to Kafka topic: submission.results.topic", submissionId);
    }
}