package com.contract.service;

import com.contract.entity.User;

import java.util.List;

public interface UserService {
    User findByUsername(String username);
    List<User> findAll();
    void save(User user);
    void update(User user);
    void delete(Integer id);
}