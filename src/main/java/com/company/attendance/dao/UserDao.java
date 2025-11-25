package com.company.attendance.dao;

import com.company.attendance.model.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserDao {
    User findByUsername(@Param("username") String username);
    User findById(@Param("id") Integer id);
    List<User> findAll();
    void insert(User user);
    void update(User user);
    void delete(@Param("id") Integer id);
}