package com.leetcode.app.evaluationservice.repository;

import com.leetcode.app.evaluationservice.entity.Submission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SubmissionRepository extends JpaRepository<Submission, Long> {
    // Şimdilik standart metotlar bizim için yeterli.
}
