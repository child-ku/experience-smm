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
    List<User> findByDepartmentId(@Param("departmentId") Integer departmentId);
    int insert(User user);
    int update(User user);
    int delete(@Param("id") Integer id);
}