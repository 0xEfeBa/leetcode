package com.leetcode.app.cacheupdaterservice.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.Data;

@Data
@JsonIgnoreProperties(ignoreUnknown = true)
public class DebeziumSubmissionEvent {
    private Payload payload;

    @Data
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Payload {
        private Submission after;
        private String op; // 'c' for create, 'u' for update, 'd' for delete

        @Data
        @JsonIgnoreProperties(ignoreUnknown = true)
        public static class Submission {
            private Long id;
            private Long user_id; // Debezium typically uses snake_case for column names
            private Long problem_id;
            private String status;
            // Add other fields from your submissions table if needed, e.g., score, contest_id
            // private Integer score;
            // private Long contest_id;
        }
    }
}
