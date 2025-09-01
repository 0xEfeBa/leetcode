package com.leetcode.app.problemservice.repository;

import com.leetcode.app.problemservice.entity.Problem;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProblemRepository extends JpaRepository<Problem, Long> {
   Page<Problem> findByDifficulty(String difficulty, Pageable pageable);
}
