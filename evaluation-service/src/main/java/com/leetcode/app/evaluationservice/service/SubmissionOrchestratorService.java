package com.leetcode.app.evaluationservice.service;

import com.leetcode.app.evaluationservice.client.ProblemServiceClient;
import com.leetcode.app.evaluationservice.dto.SubmissionRequest;
import com.leetcode.app.evaluationservice.dto.SubmissionResponse;
import com.leetcode.app.evaluationservice.dto.SubmissionDetailDto; // New import
import com.leetcode.app.evaluationservice.entity.Submission;
import com.leetcode.app.evaluationservice.exception.ResourceNotFoundException;
import com.leetcode.app.evaluationservice.repository.SubmissionRepository;
import java.util.List;
import java.util.stream.Collectors;
import java.time.LocalDateTime; // Added this import
import org.springframework.transaction.annotation.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import com.leetcode.app.common.dto.KafkaSubmissionMessage;
import com.leetcode.app.common.dto.KafkaResultMessage;
import com.leetcode.app.common.dto.Status; // Updated import

@Service
@RequiredArgsConstructor
@Slf4j
public class SubmissionOrchestratorService {

    private final SubmissionRepository submissionRepository;
    private final KafkaProducerService kafkaProducerService;
    private final ProblemServiceClient problemServiceClient;

    @Transactional
    public SubmissionResponse createAndDispatchSubmission(SubmissionRequest request, Long userId) {
        // Validate problemId by calling problem-service
        problemServiceClient.findProblemById(request.getProblemId());

        Submission submission = new Submission();
        submission.setProblemId(request.getProblemId());
        submission.setUserId(userId);
        submission.setCode(request.getCode());
        submission.setLanguage(request.getLanguage());
        submission.setStatus(Status.PENDING);
        submission.setCreatedAt(LocalDateTime.now());
        submission.setUpdatedAt(LocalDateTime.now());

        Submission savedSubmission = submissionRepository.save(submission);
        log.info("Submission saved with id: {}", savedSubmission.getId());

        KafkaSubmissionMessage kafkaMessage = KafkaSubmissionMessage.builder()
                .submissionId(savedSubmission.getId())
                .problemId(savedSubmission.getProblemId())
                .code(savedSubmission.getCode())
                .language(savedSubmission.getLanguage())
                .contestId(request.getContestId())
                .userId(userId)
                .build();

        kafkaProducerService.sendSubmissionTask(kafkaMessage);
        log.info("Submission ID: {} sent to Kafka topic", savedSubmission.getId());

        return new SubmissionResponse(savedSubmission.getId());
    }

    @Transactional(readOnly = true)
    public List<SubmissionDetailDto> getAllSubmissions() {
        List<Submission> submissions = submissionRepository.findAll();
        return submissions.stream()
                .map(this::toSubmissionDetailDto)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public SubmissionDetailDto getSubmissionDetails(Long id) {
        Submission submission = submissionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Submission not found with id: " + id));
        return toSubmissionDetailDto(submission);
    }

    private SubmissionDetailDto toSubmissionDetailDto(Submission submission) {
        return new SubmissionDetailDto(
                submission.getId(),
                submission.getProblemId(),
                submission.getUserId(),
                submission.getCode(),
                submission.getLanguage(),
                submission.getStatus(),
                submission.getExecutionTimeMs(),
                submission.getMemoryUsedMb(),
                submission.getErrorMessage(),
                submission.getCreatedAt(),
                submission.getUpdatedAt()
        );
    }

    @Transactional
    public void processEvaluationResult(KafkaResultMessage message) {
        Submission submission = submissionRepository.findById(message.getSubmissionId())
                .orElseThrow(() -> new ResourceNotFoundException("Submission not found with ID: " + message.getSubmissionId()));

        submission.setStatus(message.getStatus());
        submission.setExecutionTimeMs(message.getExecutionTimeMs());
        submission.setMemoryUsedMb(message.getMemoryUsedMb());
        submission.setErrorMessage(message.getError());

        submissionRepository.save(submission);
        log.info("Updated submission ID: {} with status: {}", message.getSubmissionId(), message.getStatus());
    }
}
