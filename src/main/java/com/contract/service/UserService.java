package com.contract.service;

import com.contract.model.User;

import java.util.List;

public interface UserService {
    User findByUsername(String username);
    User findById(Integer id);
    List<User> findAll();
    void save(User user);
    void update(User user);
    void delete(Integer id);
    List<User> findUsersByRoleName(String roleName);
}