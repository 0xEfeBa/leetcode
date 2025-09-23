package com.leetcode.app.evaluationservice.consumer;

import com.leetcode.app.evaluationservice.service.SubmissionOrchestratorService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

import com.leetcode.app.common.dto.KafkaResultMessage;

@Component
@Slf4j
@RequiredArgsConstructor
public class SubmissionResultConsumer {

    private final SubmissionOrchestratorService submissionOrchestratorService;

    @KafkaListener(topics = "submission.results.topic", groupId = "evaluation-service-group")
    public void listen(KafkaResultMessage message) {
        log.info("Received evaluation result for submission ID: {}", message.getSubmissionId());
        submissionOrchestratorService.processEvaluationResult(message);
    }
}
