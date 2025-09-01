package com.leetcode.app.evaluationservice.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@FeignClient(name = "problem-service", url = "${app.services.problem-service.url}")
public interface ProblemServiceClient {

    @GetMapping("/api/v1/problems/{id}")
    void findProblemById(@PathVariable Long id);
}
