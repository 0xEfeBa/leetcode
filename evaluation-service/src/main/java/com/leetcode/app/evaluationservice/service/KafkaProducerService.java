package com.leetcode.app.evaluationservice.service;

import com.leetcode.app.evaluationservice.dto.KafkaSubmissionMessage;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class KafkaProducerService {

    private final KafkaTemplate<String, Object> kafkaTemplate;

    @Value("${app.kafka.topics.submissions}")
    private String submissionsTopic;

    public void sendSubmissionTask(KafkaSubmissionMessage message) {
        kafkaTemplate.send(submissionsTopic, message);
    }
}
