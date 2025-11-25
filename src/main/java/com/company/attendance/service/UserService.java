package com.company.attendance.service;

import com.company.attendance.model.User;

import java.util.List;

public interface UserService {
    /**
     * 根据ID查询用户
     * @param id 用户ID
     * @return 用户对象
     */
    User findById(Integer id);

    /**
     * 根据用户名查询用户
     * @param username 用户名
     * @return 用户对象
     */
    User findByUsername(String username);

    /**
     * 查询所有用户
     * @return 用户列表
     */
    List<User> findAll();

    /**
     * 保存用户
     * @param user 用户对象
     * @return 保存后的用户对象
     */
    User save(User user);

    /**
     * 更新用户
     * @param user 用户对象
     * @return 更新后的用户对象
     */
    User update(User user);

    /**
     * 删除用户
     * @param id 用户ID
     */
    void delete(Integer id);
}
