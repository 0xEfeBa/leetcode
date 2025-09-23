package com.leetcode.app.problemservice.dto;

import com.leetcode.app.problemservice.entity.Difficulty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProblemDetailDto {
    private Long id;
    private String title;
    private ProblemContentDto content;
    private Difficulty difficulty;
    private List<CodeTemplateDto> codeTemplates;
    private List<TestCaseDto> testCases;
}
