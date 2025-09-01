package com.leetcode.app.userservice.controller;


import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.leetcode.app.userservice.dto.AuthResponse;
import com.leetcode.app.userservice.dto.GoogleTokenRequest;
import com.leetcode.app.userservice.dto.RefreshTokenRequest;
import com.leetcode.app.userservice.service.AuthService;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {
    
    private final AuthService authService;

    @PostMapping("/google/callback")
    public ResponseEntity<AuthResponse> handleGoogleCallback(@RequestBody GoogleTokenRequest tokenRequest){
        try{
            AuthResponse response = authService.handleGoogleCallback(tokenRequest);
            return ResponseEntity.ok(response);
        }catch(Exception e){
            return ResponseEntity.status(401).body(null);
        }
    }

    @PostMapping("/refreshtoken")
    public ResponseEntity<AuthResponse> refreshToken(@RequestBody RefreshTokenRequest request) {
        try {
            AuthResponse response = authService.refreshAccessToken(request.getRefreshToken());
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(null);
        }
    }
}
