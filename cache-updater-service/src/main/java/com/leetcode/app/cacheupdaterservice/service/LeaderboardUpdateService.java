package com.leetcode.app.cacheupdaterservice.service;

import com.leetcode.app.cacheupdaterservice.dto.DebeziumSubmissionEvent;
import com.leetcode.app.cacheupdaterservice.dto.LeaderboardUpdateEvent;
import com.leetcode.app.cacheupdaterservice.client.ProblemServiceClient;
import com.leetcode.app.cacheupdaterservice.repository.SubmissionRepository;
import com.leetcode.app.cacheupdaterservice.entity.Submission;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

@Service
@RequiredArgsConstructor
public class LeaderboardUpdateService {

    private final RedisTemplate<String, String> redisTemplate;
    private final ProblemServiceClient problemServiceClient;
    private final KafkaProducerService kafkaProducerService;
    private final SubmissionRepository submissionRepository;

    public void processSubmissionEvent(DebeziumSubmissionEvent event) {
        // Only process 'u' (update) operations and 'ACCEPTED' status
        if ("u".equals(event.getPayload().getOp()) &&
            "ACCEPTED".equals(event.getPayload().getAfter().getStatus())) {

            Long userId = event.getPayload().getAfter().getUser_id();
            // Long problemId = event.getPayload().getAfter().getProblem_id(); // No longer directly used for score calc
            String contestId = "contest123"; // Placeholder, needs to be dynamic, or derived from submission

            // Recalculate total score from all ACCEPTED submissions for this user in this contest
            // ASSUMPTION: Submission entity now has contestId, or contestId can be derived from problemId
            // For now, using findByUserIdAndStatus, assuming score is per submission and sums up
            List<Submission> acceptedSubmissions = submissionRepository.findByUserIdAndStatus(userId, "ACCEPTED");

            Double newTotalScore = acceptedSubmissions.stream()
                                    .mapToDouble(Submission::getScore)
                                    .sum();

            // Update Redis Sorted Set
            redisTemplate.opsForZSet().add("leaderboard:" + contestId, userId.toString(), newTotalScore);

            // Publish update event to Kafka
            LeaderboardUpdateEvent updateEvent = new LeaderboardUpdateEvent(userId, contestId, newTotalScore);
            kafkaProducerService.sendLeaderboardUpdate(updateEvent);

            System.out.println("Leaderboard updated for user " + userId + " in contest " + contestId + " with new score " + newTotalScore);
        }
    }
}
