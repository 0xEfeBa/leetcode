package com.leetcode.app.cacheupdaterservice.consumer;

import com.leetcode.app.cacheupdaterservice.dto.DebeziumSubmissionEvent;
import com.leetcode.app.cacheupdaterservice.service.LeaderboardUpdateService;
import lombok.RequiredArgsConstructor;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class SubmissionEventConsumer {

    private final LeaderboardUpdateService leaderboardUpdateService;

    @KafkaListener(topics = "${app.kafka.topics.submission-events}", groupId = "${spring.kafka.consumer.group-id}")
    public void listen(DebeziumSubmissionEvent event) {
        System.out.println("Received Debezium event: " + event);
        leaderboardUpdateService.processSubmissionEvent(event);
    }
}
