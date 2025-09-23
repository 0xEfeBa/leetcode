package com.leetcode.app.problemservice.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProblemContentDto {
    private String mainText;
    private List<ExampleDto> examples;
    private List<String> constraints;
    private List<HintDto> hints;
    private List<String> notes;
}
