package com.leetcode.app.problemservice.dto;

import com.leetcode.app.problemservice.entity.Difficulty;
import lombok.Data;

@Data
public class ProblemSummaryDto {
    private Long id;
    private String title;
    private Difficulty difficulty;
}
