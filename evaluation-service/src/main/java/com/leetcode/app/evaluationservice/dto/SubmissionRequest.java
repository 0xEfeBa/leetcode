package com.leetcode.app.evaluationservice.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class SubmissionRequest {

    @NotNull(message = "Problem ID cannot be null")
    private Long problemId;

    @NotNull(message = "Contest ID cannot be null")
    private Long contestId;

    @NotBlank(message = "Language cannot be blank")
    private String language;

    @NotBlank(message = "Code cannot be blank")
    private String code;
}
