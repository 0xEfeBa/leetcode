package com.leetcode.app.cacheupdaterservice.repository;

import com.leetcode.app.cacheupdaterservice.entity.Submission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SubmissionRepository extends JpaRepository<Submission, Long> {
    // Method to find all ACCEPTED submissions for a given user and problem
    List<Submission> findByUserIdAndProblemIdAndStatus(Long userId, Long problemId, String status);

    // Method to find all ACCEPTED submissions for a given user (for total score calculation across problems)
    List<Submission> findByUserIdAndStatus(Long userId, String status);

    // If contestId is part of Submission entity, you might need:
    // List<Submission> findByUserIdAndContestIdAndStatus(Long userId, Long contestId, String status);
}
