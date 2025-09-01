package com.leetcode.app.userservice.security;


import java.util.Date;
import java.util.Base64;

import javax.crypto.SecretKey;

import org.springframework.stereotype.Component;

import com.leetcode.app.userservice.config.JwtProperties;
import com.leetcode.app.userservice.dto.AuthResponse;
import com.leetcode.app.userservice.entity.User;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.SignatureException;
import io.jsonwebtoken.MalformedJwtException;
import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.UnsupportedJwtException;

import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;

@Component
@RequiredArgsConstructor
public class JwtProvider {

    private final JwtProperties jwtProperties;
    private SecretKey secretKey;

    @PostConstruct
    public void init(){
        // 1. .env dosyasından gelen Base64 formatlı metni al
        String base64Secret = jwtProperties.getSecretKey();
        
        System.out.println("=== DEBUG: JWT_SECRET Value ===");
        System.out.println("Secret Key: '" + base64Secret + "'");
        System.out.println("Secret Key Length: " + (base64Secret != null ? base64Secret.length() : "null"));
        System.out.println("Secret Key Contains '_': " + (base64Secret != null ? base64Secret.contains("_") : "null"));
        System.out.println("=================================");
        
        // 2. Bu metni, orijinal byte dizisine geri çöz (decode et)
        byte[] keyBytes = Base64.getDecoder().decode(base64Secret);
        
        // 3. Artık çözülmüş, ham byte'ları kullanarak güvenli anahtarı oluştur
        this.secretKey = Keys.hmacShaKeyFor(keyBytes);
    }

    public AuthResponse generateTokens( User user){
        String accessToken = createAccessToken(user);
        String refreshToken = createRefreshToken(user);
        return new AuthResponse(accessToken, refreshToken);
    }
    
    private String createAccessToken(User user){
        Date now = new Date();
        Date expiryDate = new Date(now.getTime() + jwtProperties.getAccessTokenExpirationMs());

        return Jwts.builder()
        .subject(user.getId().toString()) 
        .claim("email", user.getEmail())
        .claim("name", user.getName())
        .issuedAt(now)   
        .expiration(expiryDate)
        .signWith(secretKey)
        .compact();
    }
    private String createRefreshToken(User user){
        Date now = new Date();
        Date expiryDate = new Date(now.getTime() + jwtProperties.getRefreshTokenExpirationMs());

        return Jwts.builder()
        .subject(user.getId().toString())
        .issuedAt(now) 
        .expiration(expiryDate)  
        .signWith(secretKey)
        .compact();
    }
    
    public Claims validateRefreshToken(String refreshToken) {
        try {
            return Jwts.parser()
                    .verifyWith(secretKey)
                    .build()
                    .parseSignedClaims(refreshToken)
                    .getPayload();
        } catch (SignatureException ex) {
            throw new IllegalArgumentException("Invalid JWT signature", ex);
        } catch (MalformedJwtException ex) {
            throw new IllegalArgumentException("Invalid JWT token", ex);
        } catch (ExpiredJwtException ex) {
            throw new IllegalArgumentException("Expired JWT token", ex);
        } catch (UnsupportedJwtException ex) {
            throw new IllegalArgumentException("Unsupported JWT token", ex);
        } catch (IllegalArgumentException ex) {
            throw new IllegalArgumentException("JWT claims string is empty.", ex);
        }
    }
}
