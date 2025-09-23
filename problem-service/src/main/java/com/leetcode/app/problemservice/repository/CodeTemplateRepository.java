package com.leetcode.app.problemservice.repository;

import com.leetcode.app.problemservice.entity.CodeTemplate;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CodeTemplateRepository extends JpaRepository<CodeTemplate, Long> {
}
