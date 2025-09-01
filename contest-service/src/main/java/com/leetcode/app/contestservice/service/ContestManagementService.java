package com.leetcode.app.contestservice.service;

import com.leetcode.app.contestservice.dto.ContestDetailDto;
import com.leetcode.app.contestservice.dto.CreateContestRequestDto;
import com.leetcode.app.contestservice.dto.UpdateContestRequestDto;
import com.leetcode.app.contestservice.entity.Contest;
import com.leetcode.app.contestservice.repository.ContestRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

// Assuming a ResourceNotFoundException exists in contest-service/exception
import com.leetcode.app.contestservice.exception.ResourceNotFoundException;

@Service
@RequiredArgsConstructor
public class ContestManagementService {

    private final ContestRepository contestRepository;

    @Transactional
    public ContestDetailDto createContest(CreateContestRequestDto createDto) {
        Contest contest = new Contest();
        contest.setTitle(createDto.getTitle());
        contest.setDescription(createDto.getDescription());
        contest.setStartTime(createDto.getStartTime());
        contest.setEndTime(createDto.getEndTime());
        // Add other fields if necessary

        Contest savedContest = contestRepository.save(contest);
        return toContestDetailDto(savedContest);
    }

    @Transactional(readOnly = true)
    public List<ContestDetailDto> getAllContests() {
        return contestRepository.findAll().stream()
                .map(this::toContestDetailDto)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public ContestDetailDto getContestById(Long id) {
        Contest contest = contestRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Contest not found with id: " + id));
        return toContestDetailDto(contest);
    }

    @Transactional
    public ContestDetailDto updateContest(Long id, UpdateContestRequestDto updateDto) {
        Contest existingContest = contestRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Contest not found with id: " + id));

        existingContest.setTitle(updateDto.getTitle());
        existingContest.setDescription(updateDto.getDescription());
        existingContest.setStartTime(updateDto.getStartTime());
        existingContest.setEndTime(updateDto.getEndTime());
        // Update other fields if necessary

        Contest updatedContest = contestRepository.save(existingContest);
        return toContestDetailDto(updatedContest);
    }

    @Transactional
    public void deleteContest(Long id) {
        if (!contestRepository.existsById(id)) {
            throw new ResourceNotFoundException("Contest not found with id: " + id);
        }
        contestRepository.deleteById(id);
    }

    // Simple mapper method within the service for now
    private ContestDetailDto toContestDetailDto(Contest contest) {
        return new ContestDetailDto(
                contest.getId(),
                contest.getTitle(),
                contest.getDescription(),
                contest.getStartTime(),
                contest.getEndTime()
        );
    }
}
