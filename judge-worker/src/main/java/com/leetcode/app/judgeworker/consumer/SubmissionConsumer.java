package com.leetcode.app.judgeworker.consumer;

import com.leetcode.app.common.dto.KafkaSubmissionMessage;
import com.leetcode.app.judgeworker.service.JudgeService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Component
@Slf4j
@RequiredArgsConstructor
public class SubmissionConsumer {

    private final JudgeService judgeService;

    @KafkaListener(
            topics = "${app.kafka.topics.submissions}",
            groupId = "${spring.kafka.consumer.group-id}"
    )
    public void listen(KafkaSubmissionMessage message) {
        log.info("Received submission to evaluate with ID: {}", message.getSubmissionId());

        judgeService.processEvaluation(message);
    }
}
