package com.leetcode.app.evaluationservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class KafkaSubmissionMessage {
    private Long submissionId;
    private Long problemId;
    private String code;
    private String language;
    private Long contestId;
    private Long userId;
}
