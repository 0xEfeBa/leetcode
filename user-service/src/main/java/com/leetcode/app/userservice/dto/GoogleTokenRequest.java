package com.leetcode.app.userservice.dto;

import lombok.Data;
import jakarta.validation.constraints.NotBlank;

@Data
public class GoogleTokenRequest {
    
    @NotBlank(message = " Google ID token cannot be blank")
    private String googleIdToken;
}
