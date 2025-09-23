package com.leetcode.app.problemservice.service;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.leetcode.app.problemservice.dto.CodeTemplateDto;
import com.leetcode.app.problemservice.dto.CreateProblemRequestDto;
import com.leetcode.app.problemservice.dto.ProblemContentDto;
import com.leetcode.app.problemservice.dto.ProblemDetailDto;
import com.leetcode.app.problemservice.dto.ProblemSummaryDto;
import com.leetcode.app.problemservice.dto.ProblemUpdateRequestDto;
import com.leetcode.app.problemservice.dto.TestCaseDto;
import com.leetcode.app.problemservice.entity.CodeTemplate;
import com.leetcode.app.problemservice.entity.Problem;
import com.leetcode.app.problemservice.entity.TestCase;
import com.leetcode.app.problemservice.exception.ResourceNotFoundException;
import com.leetcode.app.problemservice.mapper.ProblemMapper;
import com.leetcode.app.problemservice.repository.ProblemRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ProblemService {

    private final ProblemRepository problemRepository;
    private final ProblemMapper problemMapper;
    private final ObjectMapper objectMapper;

    @Transactional(readOnly = true)
    public Page<ProblemSummaryDto> getAllProblems(String difficulty, Pageable pageable) {
        Page<Problem> problemsPage;
        if (difficulty != null && !difficulty.isEmpty()) {
            // Assuming Difficulty is an enum and you want to filter by its string representation
            problemsPage = problemRepository.findByDifficulty(difficulty, pageable);
        } else {
            problemsPage = problemRepository.findAll(pageable);
        }
        return problemsPage.map(problemMapper::toProblemSummaryDto);
    }

    @Transactional(readOnly = true)
    public ProblemDetailDto getProblemById(Long id) {
        Problem problem = problemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Problem not found with id: " + id));
        return problemMapper.toProblemDetailDto(problem);
    }

    @Transactional
    public ProblemDetailDto createProblem(CreateProblemRequestDto createDto) {
        Problem problem = new Problem();
        problem.setTitle(createDto.getTitle());
        problem.setDifficulty(createDto.getDifficulty());
        problem.setContent(convertContentToJson(createDto.getContent()));

        // Map and add Code Templates
        createDto.getCodeTemplates().forEach(templateDto -> {
            CodeTemplate codeTemplate = new CodeTemplate();
            codeTemplate.setLanguage(templateDto.getLanguage());
            codeTemplate.setUserCodeTemplate(templateDto.getUserCodeTemplate());
            codeTemplate.setDriverCodeTemplate(templateDto.getDriverCodeTemplate());
            problem.addCodeTemplate(codeTemplate);
        });

        // Map and add Test Cases
        createDto.getTestCases().forEach(testCaseDto -> {
            TestCase testCase = new TestCase();
            testCase.setInput(testCaseDto.getInput());
            testCase.setExpectedOutput(testCaseDto.getExpectedOutput());
            problem.addTestCase(testCase);
        });

        Problem savedProblem = problemRepository.save(problem);
        return problemMapper.toProblemDetailDto(savedProblem);
    }

    @Transactional
    public ProblemDetailDto updateProblem(Long id, ProblemUpdateRequestDto updateDto) {
        Problem existingProblem = problemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Problem not found with id: " + id));

        existingProblem.setTitle(updateDto.getTitle());
        existingProblem.setDifficulty(updateDto.getDifficulty());
        existingProblem.setContent(convertContentToJson(updateDto.getContent()));

        // Clear and update code templates
        existingProblem.getCodeTemplates().clear();
        updateDto.getCodeTemplates().forEach(templateDto -> {
            CodeTemplate codeTemplate = new CodeTemplate();
            codeTemplate.setLanguage(templateDto.getLanguage());
            codeTemplate.setUserCodeTemplate(templateDto.getUserCodeTemplate());
            codeTemplate.setDriverCodeTemplate(templateDto.getDriverCodeTemplate());
            existingProblem.addCodeTemplate(codeTemplate);
        });

        // Clear and update test cases
        existingProblem.getTestCases().clear();
        updateDto.getTestCases().forEach(testCaseDto -> {
            TestCase testCase = new TestCase();
            testCase.setInput(testCaseDto.getInput());
            testCase.setExpectedOutput(testCaseDto.getExpectedOutput());
            existingProblem.addTestCase(testCase);
        });

        Problem updatedProblem = problemRepository.save(existingProblem);
        return problemMapper.toProblemDetailDto(updatedProblem);
    }

    private String convertContentToJson(ProblemContentDto contentDto) {
        try {
            return objectMapper.writeValueAsString(contentDto);
        } catch (JsonProcessingException e) {
            // In a real application, this should be a more specific exception
            throw new IllegalStateException("Failed to serialize problem content to JSON", e);
        }
    }
}
