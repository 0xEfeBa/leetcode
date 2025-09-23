package com.leetcode.app.evaluationservice.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

import com.leetcode.app.common.dto.Status; // Updated import

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SubmissionDetailDto {
    private Long id;
    private Long problemId;
    private Long userId;
    private String code;
    private String language;
    private Status status;
    private Long executionTimeMs;
    private Long memoryUsedMb;
    private String errorMessage;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
