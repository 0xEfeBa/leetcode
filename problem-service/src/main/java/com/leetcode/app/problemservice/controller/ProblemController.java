package com.leetcode.app.problemservice.controller;

import com.leetcode.app.problemservice.dto.CreateProblemRequestDto;
import com.leetcode.app.problemservice.dto.ProblemDetailDto;
import com.leetcode.app.problemservice.dto.ProblemSummaryDto;
import com.leetcode.app.problemservice.dto.ProblemUpdateRequestDto;
import com.leetcode.app.problemservice.service.ProblemService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/problems")
@RequiredArgsConstructor
public class ProblemController {

    private final ProblemService problemService;

    @GetMapping
    public ResponseEntity<Page<ProblemSummaryDto>> getAllProblems(
            @RequestParam(required = false) String difficulty,
            @PageableDefault(size = 20, sort = "id", direction = Sort.Direction.ASC) Pageable pageable) {
        Page<ProblemSummaryDto> problems = problemService.getAllProblems(difficulty, pageable);
        return ResponseEntity.ok(problems);
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProblemDetailDto> getProblemById(@PathVariable Long id) {
        ProblemDetailDto problem = problemService.getProblemById(id);
        return ResponseEntity.ok(problem);
    }

    @PostMapping
    public ResponseEntity<ProblemDetailDto> createProblem(@Valid @RequestBody CreateProblemRequestDto createDto) {
        ProblemDetailDto createdProblem = problemService.createProblem(createDto);
        // RESTful API'lerde bir kaynak oluşturulduğunda 201 Created durumuyla
        // ve oluşturulan kaynağın kendisiyle cevap dönmek iyi bir pratiktir.
        return new ResponseEntity<>(createdProblem, HttpStatus.CREATED);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProblemDetailDto> updateProblem(@PathVariable Long id,
                                                          @Valid @RequestBody ProblemUpdateRequestDto updateDto) {
        ProblemDetailDto updatedProblem = problemService.updateProblem(id, updateDto);
        return ResponseEntity.ok(updatedProblem);
    }
}
