package com.leetcode.app.problemservice.dto;

import com.leetcode.app.problemservice.entity.Difficulty;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;

@Data
public class CreateProblemRequestDto {
    @NotBlank(message = "Title cannot be blank")
    private String title;

    private String description;

    @NotNull(message = "Difficulty cannot be null")
    private Difficulty difficulty;

    private String defaultCode;

    @NotEmpty(message = "There must be at least one test case")
    @Valid // This ensures that the objects inside the list are also validated
    private List<CreateTestCaseDto> testCases;
}
