package com.leetcode.app.problemservice.mapper;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.leetcode.app.problemservice.dto.CodeTemplateDto;
import com.leetcode.app.problemservice.dto.ProblemContentDto;
import com.leetcode.app.problemservice.dto.ProblemDetailDto;
import com.leetcode.app.problemservice.dto.ProblemSummaryDto;
import com.leetcode.app.problemservice.dto.TestCaseDto;
import com.leetcode.app.problemservice.entity.CodeTemplate;
import com.leetcode.app.problemservice.entity.Problem;
import com.leetcode.app.problemservice.entity.TestCase;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class ProblemMapper {

    private final ObjectMapper objectMapper;

    public ProblemSummaryDto toProblemSummaryDto(Problem problem) {
        if (problem == null) {
            return null;
        }
        return new ProblemSummaryDto(
                problem.getId(),
                problem.getTitle(),
                problem.getDifficulty()
        );
    }

    public ProblemDetailDto toProblemDetailDto(Problem problem) {
        if (problem == null) {
            return null;
        }

        ProblemContentDto contentDto = parseContent(problem.getContent());
        List<CodeTemplateDto> codeTemplateDtos = problem.getCodeTemplates() != null
                ? problem.getCodeTemplates().stream().map(this::toCodeTemplateDto).collect(Collectors.toList())
                : Collections.emptyList();
        List<TestCaseDto> testCaseDtos = problem.getTestCases() != null
                ? problem.getTestCases().stream().map(this::toTestCaseDto).collect(Collectors.toList())
                : Collections.emptyList();

        return new ProblemDetailDto(
                problem.getId(),
                problem.getTitle(),
                contentDto,
                problem.getDifficulty(),
                codeTemplateDtos,
                testCaseDtos
        );
    }

    private ProblemContentDto parseContent(String contentJson) {
        if (contentJson == null || contentJson.isEmpty()) {
            return new ProblemContentDto();
        }
        try {
            return objectMapper.readValue(contentJson, ProblemContentDto.class);
        } catch (JsonProcessingException e) {
            // In a real application, you'd want to log this error properly.
            // For now, returning an empty object or re-throwing as a runtime exception are options.
            throw new IllegalStateException("Failed to parse problem content JSON", e);
        }
    }

    public CodeTemplateDto toCodeTemplateDto(CodeTemplate codeTemplate) {
        if (codeTemplate == null) {
            return null;
        }
        return new CodeTemplateDto(
                codeTemplate.getLanguage(),
                codeTemplate.getUserCodeTemplate(),
                codeTemplate.getDriverCodeTemplate()
        );
    }

    public TestCaseDto toTestCaseDto(TestCase testCase) {
        if (testCase == null) {
            return null;
        }
        return new TestCaseDto(
                testCase.getInput(),
                testCase.getExpectedOutput()
        );
    }
}