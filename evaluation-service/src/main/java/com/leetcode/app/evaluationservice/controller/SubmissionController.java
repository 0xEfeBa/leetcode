package com.leetcode.app.evaluationservice.controller;

import com.leetcode.app.evaluationservice.dto.SubmissionRequest;
import com.leetcode.app.evaluationservice.dto.SubmissionResponse;
import com.leetcode.app.evaluationservice.dto.SubmissionDetailDto;
import com.leetcode.app.evaluationservice.service.SubmissionOrchestratorService;
import java.util.List;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/submissions")
@RequiredArgsConstructor
public class SubmissionController {

    private final SubmissionOrchestratorService submissionOrchestratorService;

    @PostMapping
    public ResponseEntity<SubmissionResponse> submitCode(
            @Valid @RequestBody SubmissionRequest request,
            @RequestHeader("X-User-ID") Long userId) {

        SubmissionResponse response = submissionOrchestratorService.createAndDispatchSubmission(request, userId);

        // İsteğin başarıyla kabul edildiğini ve arka planda işleme alındığını
        // belirtmek için 202 Accepted durum kodunu dönüyoruz.
        return new ResponseEntity<>(response, HttpStatus.ACCEPTED);
    }

    @GetMapping
    public ResponseEntity<List<SubmissionDetailDto>> getAllSubmissions() {
        List<SubmissionDetailDto> submissions = submissionOrchestratorService.getAllSubmissions();
        return ResponseEntity.ok(submissions);
    }

    @GetMapping("/{id}")
    public ResponseEntity<SubmissionDetailDto> getSubmissionById(@PathVariable Long id) {
        SubmissionDetailDto submission = submissionOrchestratorService.getSubmissionDetails(id);
        return ResponseEntity.ok(submission);
    }
}
