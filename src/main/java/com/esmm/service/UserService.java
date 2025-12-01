package com.esmm.service;

import com.esmm.entity.User;

/**
 * 用户Service接口
 */
public interface UserService {
    
    /**
     * 根据用户名查询用户
     */
    User findByUsername(String username);
    
    /**
     * 保存用户
     */
    void save(User user);
    
    /**
     * 更新用户
     */
    void update(User user);
    
    /**
     * 删除用户
     */
    void delete(Long id);
    
    /**
     * 根据ID查询用户
     */
    User findById(Long id);
    
    /**
     * 检查用户名是否存在
     */
    boolean existsByUsername(String username);
}