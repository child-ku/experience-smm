package com.contract.mapper;

import com.contract.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserMapper {
    User findByUsername(@Param("username") String username);
    List<User> findAll();
    void insert(User user);
    void update(User user);
    void delete(@Param("id") Integer id);
}