package com.leetcode.app.userservice.service;

import org.springframework.stereotype.Service;

import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.leetcode.app.userservice.dto.AuthResponse;
import com.leetcode.app.userservice.dto.GoogleTokenRequest;
import com.leetcode.app.userservice.entity.User;
import com.leetcode.app.userservice.repository.UserRepository;
import com.leetcode.app.userservice.security.GoogleTokenVerifier;
import com.leetcode.app.userservice.security.JwtProvider;
import com.leetcode.app.userservice.exception.ResourceNotFoundException;

import io.jsonwebtoken.Claims;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

import com.leetcode.app.userservice.dto.AuthResponse;
import com.leetcode.app.userservice.security.JwtProvider;
import io.jsonwebtoken.Claims; // Yeni import
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;
    private final JwtProvider jwtProvider;

    public AuthResponse processOAuth2PostLogin(String googleId, String email, String name, String pictureUrl) {
        Optional<User> existingUser = userRepository.findByEmail(email);
        User user;
        if (existingUser.isPresent()) {
            user = existingUser.get();
            // Update user details if necessary
            user.setGoogleId(googleId);
            user.setName(name);
            user.setPictureUrl(pictureUrl);
        } else {
            user = User.builder()
                    .googleId(googleId)
                    .email(email)
                    .name(name)
                    .pictureUrl(pictureUrl)
                    .build();
        }
        userRepository.save(user);
        return jwtProvider.generateTokens(user);
    }

    public AuthResponse refreshTokens(String refreshToken) {
        Claims claims = jwtProvider.validateRefreshToken(refreshToken);
        String userId = claims.getSubject();
        
        User user = userRepository.findById(Long.valueOf(userId))
                                  .orElseThrow(() -> new IllegalArgumentException("User not found for refresh token"));
        
        return jwtProvider.generateTokens(user);
    }
}
