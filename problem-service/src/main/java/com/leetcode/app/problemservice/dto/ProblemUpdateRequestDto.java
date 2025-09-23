package com.leetcode.app.problemservice.dto;

import com.leetcode.app.problemservice.entity.Difficulty;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProblemUpdateRequestDto {

    @NotBlank(message = "Title cannot be blank")
    private String title;

    @NotNull(message = "Content cannot be null")
    @Valid
    private ProblemContentDto content;

    @NotNull(message = "Difficulty cannot be null")
    private Difficulty difficulty;

    @NotEmpty(message = "There must be at least one code template")
    @Valid
    private List<CodeTemplateDto> codeTemplates;

    @NotEmpty(message = "There must be at least one test case")
    @Valid
    private List<TestCaseDto> testCases;
}
