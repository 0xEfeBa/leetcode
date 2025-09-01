package com.leetcode.app.cacheupdaterservice.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@FeignClient(name = "problem-service", url = "${feign.client.config.problem-service.url}")
public interface ProblemServiceClient {

    @GetMapping("/api/v1/problems/{id}/score")
    Integer getProblemScore(@PathVariable("id") Long problemId);
}
