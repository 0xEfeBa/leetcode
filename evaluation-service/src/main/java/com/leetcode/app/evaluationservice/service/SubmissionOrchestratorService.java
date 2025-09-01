package com.leetcode.app.evaluationservice.service;

import com.leetcode.app.evaluationservice.client.ProblemServiceClient;
import com.leetcode.app.evaluationservice.dto.KafkaSubmissionMessage;
import com.leetcode.app.evaluationservice.dto.SubmissionRequest;
import com.leetcode.app.evaluationservice.dto.SubmissionResponse;
import com.leetcode.app.evaluationservice.entity.Status;
import com.leetcode.app.evaluationservice.entity.Submission;
import com.leetcode.app.evaluationservice.repository.SubmissionRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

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
}
