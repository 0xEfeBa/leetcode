package com.leetcode.app.judgeworker.dto;

import lombok.Data;

import java.util.List;

@Data
public class ProblemDetailDto {
    private Long id;
    private String title;
    private String description;
    private String difficulty;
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
