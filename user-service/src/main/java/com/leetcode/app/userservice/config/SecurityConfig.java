package com.leetcode.app.userservice.config;

import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
                // 1. CSRF korumasını devre dışı bırak
                .csrf(csrf -> csrf.disable())

                // 2. Session yönetimini STATELESS olarak ayarla
                .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))

                // 3. İstekler için yetkilendirme kurallarını tanımla
                .authorizeHttpRequests(authorize -> authorize
                        // /auth/ ile başlayan tüm isteklere izin ver
                        .requestMatchers("/auth/**").permitAll()
                        // Geri kalan tüm istekler için kimlik doğrulaması iste
                        .anyRequest().authenticated()
                );

        return http.build();
    }
}
