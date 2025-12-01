package com.esmm.service;

import com.esmm.entity.User;

import java.util.List;

public interface UserService {

    /**
     * 根据ID查找用户
     * @param id 用户ID
     * @return 用户实体
     */
    User findById(Long id);

    /**
     * 根据用户名查找用户
     * @param username 用户名
     * @return 用户实体
     */
    User findByUsername(String username);

    /**
     * 根据用户名和状态查找用户
     * @param username 用户名
     * @param status 状态
     * @return 用户实体
     */
    User findByUsernameAndStatus(String username, String status);

    /**
     * 查找所有用户
     * @return 用户列表
     */
    List<User> findAll();

    /**
     * 保存用户
     * @param user 用户实体
     * @return 保存后的用户实体
     */
    User save(User user);

    /**
     * 更新用户
     * @param user 用户实体
     * @return 更新后的用户实体
     */
    User update(User user);

    /**
     * 根据ID删除用户
     * @param id 用户ID
     */
    void deleteById(Long id);

    /**
     * 用户登录
     * @param username 用户名
     * @param password 密码
     * @return 登录成功的用户实体
     */
    User login(String username, String password);

}