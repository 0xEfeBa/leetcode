package com.leetcode.app.judgeworker.dto;

import com.leetcode.app.judgeworker.entity.Status;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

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
