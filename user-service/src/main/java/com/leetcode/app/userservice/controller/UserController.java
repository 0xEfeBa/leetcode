package com.leetcode.app.userservice.controller;

import com.leetcode.app.userservice.exception.ResourceNotFoundException;
import com.leetcode.app.userservice.service.UserService;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseCookie;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/users")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    /**
     * Kimliği doğrulanmış kullanıcının kendi hesabını ve tüm verilerini siler.
     * @param principal Kimliği doğrulanmış kullanıcının bilgileri.
     * @param response HttpServletResponse objesi, cookie'yi silmek için kullanılır.
     * @return Başarılı bir yanıt (200 OK) veya kullanıcı bulunamazsa 404 Not Found.
     */
    @DeleteMapping("/me")
    public ResponseEntity<Void> deleteCurrentUser(@AuthenticationPrincipal OAuth2User principal,
                                                  HttpServletResponse response) {
        String email = principal.getAttribute("email");

        try {
            userService.deleteUserByEmail(email);
        } catch (ResourceNotFoundException e) {
            // Kullanıcı zaten silinmişse veya bulunamazsa 404 dönebiliriz.
            // Ancak bu endpoint'e sadece kimliği doğrulanmış kullanıcılar erişebileceği için
            // bu durum nadiren yaşanmalı. Yine de defensive programming için ekliyoruz.
            return ResponseEntity.status(HttpStatus.NOT_FOUND).build();
        }

        // Kullanıcıyı sildikten sonra oturumunu da sonlandırıyoruz.
        ResponseCookie cookie = ResponseCookie.from("refreshToken", "")
                .httpOnly(true)
                .secure(true) // HTTPS kullanılıyorsa true olmalı
                .path("/")
                .maxAge(0) // Cookie'yi hemen sil
                .sameSite("Strict")
                .build();

        response.addHeader(HttpHeaders.SET_COOKIE, cookie.toString());
        return ResponseEntity.ok().build();
    }
}