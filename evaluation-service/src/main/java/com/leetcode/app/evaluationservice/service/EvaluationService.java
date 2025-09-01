package com.leetcode.app.evaluationservice.service;


import com.leetcode.app.evaluationservice.dto.KafkaSubmissionMessage;
import com.leetcode.app.evaluationservice.dto.SubmissionRequest;
import com.leetcode.app.evaluationservice.dto.SubmissionResponse;
import com.leetcode.app.evaluationservice.entity.Status;
import com.leetcode.app.evaluationservice.entity.Submission;
import com.leetcode.app.evaluationservice.repository.SubmissionRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

@Service

@RequiredArgsConstructor
@Slf4j
public class EvaluationService {
    private final SubmissionRepository submissionRepository;
    private final KafkaTemplate<String, Object> kafkaTemplate;

    @Value("${app.kafka.topics.submissions}")
    private String submissionsTopic;

    @Transactional
    public SubmissionResponse handleSubmission(SubmissionRequest requestDto, Long userId){
        Submission submission = new Submission();
        submission.setProblemId(requestDto.getProblemId());
        submission.setUserId(userId);
        submission.setCode(requestDto.getCode());
        submission.setLanguage(requestDto.getLanguage());
        submission.setStatus(Status.PENDING);


        Submission savedSubmission = submissionRepository.save(submission);
        log.info("Submission saved with id: {}", savedSubmission.getId());

        KafkaSubmissionMessage kafkaMessage = KafkaSubmissionMessage.builder()
                .submissionId(savedSubmission.getId())
                .problemId(savedSubmission.getProblemId())
                .code(savedSubmission.getCode())
                .language(savedSubmission.getLanguage())
                .build();


        kafkaTemplate.send(submissionsTopic, kafkaMessage);
        log.info("Submisson ID: {} sent to Kafka topic: {}", savedSubmission.getId(), submissionsTopic);

        return new SubmissionResponse(savedSubmission.getId());
    }

}
