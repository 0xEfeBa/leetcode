package com.leetcode.app.problemservice.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class CreateTestCaseDto {
    @NotBlank
    private String input;

    @NotBlank
    private String expectedOutput;
}
