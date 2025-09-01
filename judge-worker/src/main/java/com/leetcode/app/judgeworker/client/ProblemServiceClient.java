package com.leetcode.app.judgeworker.client;

import com.leetcode.app.judgeworker.dto.ProblemDetailDto;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@FeignClient(name = "problem-service")
public interface ProblemServiceClient {

    @GetMapping("/api/v1/problems/{id}")
    ProblemDetailDto getProblemById(@PathVariable("id") Long id);
}
