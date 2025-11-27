package com.essm.mapper;

import com.essm.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface UserMapper {
    User findByUsername(@Param("username") String username);
    User findById(@Param("id") Integer id);
    List<User> findAll();
    List<User> findByRole(@Param("role") String role);
    List<User> findByDepartment(@Param("department") String department);
    void insert(User user);
    void update(User user);
    void delete(@Param("id") Integer id);
}
