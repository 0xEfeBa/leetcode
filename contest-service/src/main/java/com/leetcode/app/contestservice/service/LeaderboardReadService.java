package com.leetcode.app.contestservice.service;

import com.leetcode.app.contestservice.dto.LeaderboardEntryDto;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.ZSetOperations;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class LeaderboardReadService {

    private final RedisTemplate<String, String> redisTemplate;

    public List<LeaderboardEntryDto> getLeaderboard(Long contestId) {
        String leaderboardKey = "leaderboard:" + contestId; // Key format from cache-updater-service

        ZSetOperations<String, String> zSetOperations = redisTemplate.opsForZSet();

        // Get all members from the sorted set, ordered by score descending
        Set<ZSetOperations.TypedTuple<String>> leaderboard = zSetOperations.reverseRangeWithScores(leaderboardKey, 0, -1);

        if (leaderboard == null) {
            return List.of(); // Return empty list if no leaderboard found
        }

        return leaderboard.stream()
                .map(tuple -> new LeaderboardEntryDto(Long.parseLong(tuple.getValue()), tuple.getScore()))
                .collect(Collectors.toList());
    }
}
