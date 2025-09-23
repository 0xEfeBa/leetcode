package com.leetcode.app.problemservice.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class CodeTemplateDto {
    private String language;
    private String userCodeTemplate;
    private String driverCodeTemplate;
}
