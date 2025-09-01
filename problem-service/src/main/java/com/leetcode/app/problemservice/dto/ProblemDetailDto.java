package com.leetcode.app.problemservice.dto;

import com.leetcode.app.problemservice.entity.Difficulty;
import lombok.Data;

import java.util.List;

@Data
public class ProblemDetailDto {
    private Long id;
    private String title;
    private String description;
    private Difficulty difficulty;
    private String defaultCode;
    private String userCodeTemplate;
    private String driverCodeTemplate;
    private String userCodeTemplatePython;
    private String driverCodeTemplatePython;
    private String userCodeTemplateCsharp;
    private String driverCodeTemplateCsharp;
    private String userCodeTemplateJavascript;
    private String driverCodeTemplateJavascript;
    private List<TestCaseDto> testCases;
}
