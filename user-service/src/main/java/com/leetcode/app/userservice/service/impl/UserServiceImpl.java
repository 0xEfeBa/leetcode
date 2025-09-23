package com.leetcode.app.userservice.service.impl;

import com.leetcode.app.userservice.exception.ResourceNotFoundException;
import com.leetcode.app.userservice.repository.UserRepository;
import com.leetcode.app.userservice.service.UserService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    @Override
    @Transactional
    public void deleteCurrentUser(Long userId) {
        // TODO: Kullanıcıya ait tüm verileri (örneğin, gönderimler, çözülen problemler vb.) sil.
        // Bu kısım, veritabanı şemasına ve diğer servislerin bağımlılıklarına göre değişir.
        // Genellikle cascading delete ayarları veya manuel silme sorguları gerektirir.
        // Şimdilik sadece kullanıcıyı siliyoruz, ancak gerçek bir uygulamada bu çok daha kapsamlı olmalıdır.
        userRepository.deleteById(userId);
    }

    @Override
    @Transactional
    public void deleteUserByEmail(String email) {
        userRepository.findByEmail(email)
                .ifPresentOrElse(
                    user -> userRepository.deleteById(user.getId()),
                    () -> { throw new ResourceNotFoundException("User not found with email: " + email); }
                );
    }
}