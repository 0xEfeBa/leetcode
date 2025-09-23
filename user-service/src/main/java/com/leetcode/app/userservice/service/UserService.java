package com.leetcode.app.userservice.service;

public interface UserService {
    void deleteCurrentUser(Long userId);
    void deleteUserByEmail(String email); // YENİ
}