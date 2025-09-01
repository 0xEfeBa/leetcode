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

@Service
@RequiredArgsConstructor
public class AuthService {
    
   private final GoogleTokenVerifier googleTokenVerifier;
   private final UserRepository userRepository;
   private final JwtProvider jwtProvider;

   @Transactional
   public AuthResponse handleGoogleCallback(GoogleTokenRequest tokenRequest)throws Exception{

      GoogleIdToken.Payload payload = googleTokenVerifier.verify(tokenRequest.getGoogleIdToken());

      String googleId = payload.getSubject();
      String email = payload.getEmail();
      String name = (String) payload.get("name");
      String pictureUrl = (String) payload.get("picture");


      User user = userRepository.findByEmail(email)
      .map(existingUser->{
      existingUser.setName(name);
      existingUser.setPictureUrl(pictureUrl);
      return existingUser;
   })
   .orElseGet(()->{
      User newUser = new User();
      newUser.setGoogleId(googleId);
      newUser.setEmail(email);
      newUser.setName(name);
      newUser.setPictureUrl(pictureUrl);
      return userRepository.save(newUser);
   });
   return jwtProvider.generateTokens(user);
   }

   @Transactional
   public AuthResponse refreshAccessToken(String refreshToken) {
        Claims claims = jwtProvider.validateRefreshToken(refreshToken);
        Long userId = Long.parseLong(claims.getSubject());

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found with id: " + userId));

        return jwtProvider.generateTokens(user);
    }
}
