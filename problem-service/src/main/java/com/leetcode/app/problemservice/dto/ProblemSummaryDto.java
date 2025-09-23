package com.leetcode.app.problemservice.dto;

import com.leetcode.app.problemservice.entity.Difficulty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProblemSummaryDto {
    private Long id;
    private String title;
    private Difficulty difficulty;
}
