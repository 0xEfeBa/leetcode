package com.leetcode.app.contestservice.controller;

import com.leetcode.app.contestservice.dto.ContestDetailDto;
import com.leetcode.app.contestservice.dto.CreateContestRequestDto;
import com.leetcode.app.contestservice.dto.LeaderboardEntryDto;
import com.leetcode.app.contestservice.dto.UpdateContestRequestDto;
import com.leetcode.app.contestservice.service.ContestManagementService;
import com.leetcode.app.contestservice.service.LeaderboardReadService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/contests")
@RequiredArgsConstructor
public class ContestController {

    private final ContestManagementService contestManagementService;
    private final LeaderboardReadService leaderboardReadService;

    // CRUD Endpoints for Contest Management
    @PostMapping
    public ResponseEntity<ContestDetailDto> createContest(@Valid @RequestBody CreateContestRequestDto createDto) {
        ContestDetailDto createdContest = contestManagementService.createContest(createDto);
        return new ResponseEntity<>(createdContest, HttpStatus.CREATED);
    }

    @GetMapping
    public ResponseEntity<List<ContestDetailDto>> getAllContests() {
        List<ContestDetailDto> contests = contestManagementService.getAllContests();
        return ResponseEntity.ok(contests);
    }

    @GetMapping("/{id}")
    public ResponseEntity<ContestDetailDto> getContestById(@PathVariable Long id) {
        ContestDetailDto contest = contestManagementService.getContestById(id);
        return ResponseEntity.ok(contest);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ContestDetailDto> updateContest(@PathVariable Long id,
                                                          @Valid @RequestBody UpdateContestRequestDto updateDto) {
        ContestDetailDto updatedContest = contestManagementService.updateContest(id, updateDto);
        return ResponseEntity.ok(updatedContest);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteContest(@PathVariable Long id) {
        contestManagementService.deleteContest(id);
        return ResponseEntity.noContent().build();
    }

    // Leaderboard API Endpoint
    @GetMapping("/{id}/leaderboard")
    public ResponseEntity<List<LeaderboardEntryDto>> getContestLeaderboard(@PathVariable("id") Long contestId) {
        List<LeaderboardEntryDto> leaderboard = leaderboardReadService.getLeaderboard(contestId);
        return ResponseEntity.ok(leaderboard);
    }
}