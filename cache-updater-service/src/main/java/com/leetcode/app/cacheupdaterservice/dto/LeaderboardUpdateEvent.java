package com.leetcode.app.cacheupdaterservice.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class LeaderboardUpdateEvent {
    private Long userId;
    private String contestId; // Assuming contestId is a string like "contest123"
    private Double newScore;
}
