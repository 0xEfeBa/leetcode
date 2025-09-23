package com.leetcode.app.userservice.controller;

import com.leetcode.app.userservice.dto.AuthResponse;
import com.leetcode.app.userservice.service.AuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseCookie;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CookieValue;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.CookieValue; // Yeni import
import com.leetcode.app.userservice.dto.AuthResponse; // Yeni import

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    // TODO: Implement refresh token endpoint
    @PostMapping("/refreshToken")
    public AuthResponse refreshToken(@CookieValue("refreshToken") String refreshToken) {
        return authService.refreshTokens(refreshToken);
    }
}
