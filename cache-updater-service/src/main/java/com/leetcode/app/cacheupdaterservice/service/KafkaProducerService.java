package com.leetcode.app.cacheupdaterservice.service;

import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

import com.leetcode.app.cacheupdaterservice.dto.LeaderboardUpdateEvent;

@Service
@RequiredArgsConstructor
public class KafkaProducerService {

    @Value("${app.kafka.topics.leaderboard-updates}")
    private String leaderboardUpdatesTopic;

    private final KafkaTemplate<String, LeaderboardUpdateEvent> kafkaTemplate;

    public void sendLeaderboardUpdate(LeaderboardUpdateEvent event) {
        kafkaTemplate.send(leaderboardUpdatesTopic, event.getUserId().toString(), event);
    }
}
