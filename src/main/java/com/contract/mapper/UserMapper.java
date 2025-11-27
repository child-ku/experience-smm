package com.contract.mapper;

import com.contract.model.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserMapper {
    User findByUsername(@Param("username") String username);
    User findById(@Param("id") Integer id);
    List<User> findAll();
    void insert(User user);
    void update(User user);
    void delete(@Param("id") Integer id);
    List<User> findByRoleName(@Param("roleName") String roleName);
}