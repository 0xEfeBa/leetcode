package com.leetcode.app.problemservice.mapper;

import com.leetcode.app.problemservice.dto.ProblemDetailDto;
import com.leetcode.app.problemservice.dto.ProblemSummaryDto;
import com.leetcode.app.problemservice.dto.TestCaseDto;
import com.leetcode.app.problemservice.entity.Problem;
import com.leetcode.app.problemservice.entity.TestCase;
import org.springframework.stereotype.Component;

import java.util.stream.Collectors;

@Component // Bu sınıfın bir Spring bileşeni olduğunu belirtiyoruz
public class ProblemMapper {

    public ProblemSummaryDto toProblemSummaryDto(Problem problem) {
        ProblemSummaryDto dto = new ProblemSummaryDto();
        dto.setId(problem.getId());
        dto.setTitle(problem.getTitle());
        dto.setDifficulty(problem.getDifficulty());
        return dto;
    }

    public ProblemDetailDto toProblemDetailDto(Problem problem) {
        ProblemDetailDto dto = new ProblemDetailDto();
        dto.setId(problem.getId());
        dto.setTitle(problem.getTitle());
        dto.setDescription(problem.getDescription());
        dto.setDifficulty(problem.getDifficulty());
        dto.setDefaultCode(problem.getDefaultCode());
        dto.setUserCodeTemplate(problem.getUserCodeTemplate());
        dto.setDriverCodeTemplate(problem.getDriverCodeTemplate());
        dto.setTestCases(problem.getTestCases().stream()
                .map(this::toTestCaseDto) 
                .collect(Collectors.toList()));
        return dto;
    }

    public TestCaseDto toTestCaseDto(TestCase testCase) {
        TestCaseDto dto = new TestCaseDto();
        dto.setInput(testCase.getInput());
        dto.setExpectedOutput(testCase.getExpectedOutput());
        return dto;
    }
}
