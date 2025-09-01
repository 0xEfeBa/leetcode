package com.leetcode.app.problemservice.service;

import com.leetcode.app.problemservice.dto.CreateProblemRequestDto;
import com.leetcode.app.problemservice.dto.ProblemDetailDto;
import com.leetcode.app.problemservice.dto.ProblemSummaryDto;
import com.leetcode.app.problemservice.dto.ProblemUpdateRequestDto;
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

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ProblemService {

    private final ProblemRepository problemRepository;
    private final ProblemMapper problemMapper; // Mapper'ı enjekte ediyoruz

    @Transactional(readOnly = true)
    public Page<ProblemSummaryDto> getAllProblems(String difficulty, Pageable pageable) {
        Page<Problem> problemsPage;
        if (difficulty != null && !difficulty.isEmpty()) {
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
        return problemMapper.toProblemDetailDto(problem); // Dönüşüm işini mapper'a devrediyoruz
    }

    @Transactional
    public ProblemDetailDto createProblem(CreateProblemRequestDto createDto) {
        Problem problem = new Problem();
        problem.setTitle(createDto.getTitle());
        problem.setDescription(createDto.getDescription());
        problem.setDifficulty(createDto.getDifficulty());
        problem.setDefaultCode(createDto.getDefaultCode());

        createDto.getTestCases().forEach(testCaseDto -> {
            TestCase testCase = new TestCase();
            testCase.setInput(testCaseDto.getInput());
            testCase.setExpectedOutput(testCaseDto.getExpectedOutput());
            problem.addTestCase(testCase);
        });

        Problem savedProblem = problemRepository.save(problem);
        return problemMapper.toProblemDetailDto(savedProblem); // Dönüşüm işini mapper'a devrediyoruz
    }

    @Transactional
    public ProblemDetailDto updateProblem(Long id, ProblemUpdateRequestDto updateDto) {
        Problem existingProblem = problemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Problem not found with id: " + id));

        existingProblem.setTitle(updateDto.getTitle());
        existingProblem.setDescription(updateDto.getDescription());
        existingProblem.setDifficulty(updateDto.getDifficulty());
        existingProblem.setDefaultCode(updateDto.getDefaultCode());

        // Handle test cases update
        // Clear existing test cases and add new ones from DTO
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
}