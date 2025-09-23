package com.leetcode.app.common.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import com.leetcode.app.common.dto.Status; // Updated import

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class KafkaResultMessage {
    private Long submissionId;
    private Status status;
    private String error;
    private long executionTimeMs;
    private long memoryUsedMb;
    private Long contestId;
    private Long problemId;
    private Long userId;
}
