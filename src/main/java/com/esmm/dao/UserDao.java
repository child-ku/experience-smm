package com.esmm.dao;

import com.esmm.entity.User;

/**
 * 用户DAO接口
 */
public interface UserDao extends BaseDao<User, Long> {
    
    /**
     * 根据用户名查询用户
     */
    User findByUsername(String username);
    
    /**
     * 根据部门查询用户列表
     */
    java.util.List<User> findByDepartment(String department);
    
    /**
     * 检查用户名是否存在
     */
    boolean existsByUsername(String username);
}