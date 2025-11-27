package com.essm.service;

import com.essm.entity.User;

import java.util.List;

public interface UserService {
    User findByUsername(String username);
    User findById(Integer id);
    List<User> findAll();
    List<User> findManagers();
    List<User> findByDepartment(String department);
    void save(User user);
    void update(User user);
    void delete(Integer id);
}
