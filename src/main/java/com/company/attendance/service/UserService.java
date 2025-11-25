package com.company.attendance.service;

import com.company.attendance.model.User;

import java.util.List;

public interface UserService {
    User findByUsername(String username);
    User findById(Integer id);
    List<User> findAll();
    void save(User user);
    void update(User user);
    void delete(Integer id);
}