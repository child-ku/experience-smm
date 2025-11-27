package com.essm.service;

import com.essm.entity.User;

import java.util.List;

public interface UserService {
    User findByUsername(String username);
    User findById(Integer id);
    List<User> findAll();
    List<User> findByDepartmentId(Integer departmentId);
    boolean save(User user);
    boolean update(User user);
    boolean delete(Integer id);
}
