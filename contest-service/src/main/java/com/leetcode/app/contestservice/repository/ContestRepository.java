package com.leetcode.app.contestservice.repository;

import com.leetcode.app.contestservice.entity.Contest;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ContestRepository extends JpaRepository<Contest, Long> {
    // Custom query methods can be added here if needed
}
