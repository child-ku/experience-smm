package com.company.attendance.dao;

import com.company.attendance.model.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserDao {
    /**
     * 根据ID查询用户
     * @param id 用户ID
     * @return 用户对象
     */
    User findById(@Param("id") Integer id);

    /**
     * 根据用户名查询用户
     * @param username 用户名
     * @return 用户对象
     */
    User findByUsername(@Param("username") String username);

    /**
     * 查询所有用户
     * @return 用户列表
     */
    List<User> findAll();

    /**
     * 插入用户
     * @param user 用户对象
     * @return 插入数量
     */
    int insert(User user);

    /**
     * 更新用户
     * @param user 用户对象
     * @return 更新数量
     */
    int update(User user);

    /**
     * 删除用户
     * @param id 用户ID
     * @return 删除数量
     */
    int delete(@Param("id") Integer id);
}
