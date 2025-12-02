package com.esmm.service;

import com.esmm.model.User;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Map;

/**
 * 用户管理服务接口
 */
public interface UserService {

    /**
     * 保存用户信息
     */
    User save(User user);

    /**
     * 根据ID查询用户
     */
    User findById(Long id);

    /**
     * 根据用户名查询用户
     */
    User findByUsername(String username);

    /**
     * 删除用户
     */
    void deleteById(Long id);

    /**
     * 查询所有用户
     */
    List<User> findAll();

    /**
     * 根据用户类型查询用户
     */
    List<User> findByUserType(User.UserType userType);

    /**
     * 更新用户状态
     */
    void updateStatus(Long id, User.UserStatus status);

    /**
     * 修改密码
     */
    void changePassword(Long id, String newPassword);

    /**
     * 检查用户名是否存在
     */
    boolean existsByUsername(String username);

    /**
     * 初始化管理员用户
     */
    void initAdminUser();

    /**
     * 根据条件分页查询用户
     */
    Page<User> findByCondition(Map<String, Object> condition, Pageable pageable);
}