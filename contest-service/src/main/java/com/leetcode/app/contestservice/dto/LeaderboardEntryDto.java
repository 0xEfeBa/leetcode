package com.leetcode.app.contestservice.dto;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LeaderboardEntryDto {
    private Long userId;
    private Double score;
    // You might want to add user details here, e.g., username, profile picture URL
    // private String username;
    // private String profilePictureUrl;
}
