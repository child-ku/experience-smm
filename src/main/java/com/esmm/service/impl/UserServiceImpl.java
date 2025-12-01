package com.esmm.service.impl;

import com.esmm.entity.User;
import com.esmm.repository.UserRepository;
import com.esmm.service.UserService;
import org.apache.shiro.crypto.hash.SimpleHash;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    /**
     * 根据ID查找用户
     * @param id 用户ID
     * @return 用户实体
     */
    @Override
    public User findById(Long id) {
        return userRepository.findById(id).orElse(null);
    }

    /**
     * 根据用户名查找用户
     * @param username 用户名
     * @return 用户实体
     */
    @Override
    public User findByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    /**
     * 根据用户名和状态查找用户
     * @param username 用户名
     * @param status 状态
     * @return 用户实体
     */
    @Override
    public User findByUsernameAndStatus(String username, String status) {
        return userRepository.findByUsernameAndStatus(username, status);
    }

    /**
     * 查找所有用户
     * @return 用户列表
     */
    @Override
    public List<User> findAll() {
        return userRepository.findAll();
    }

    /**
     * 保存用户
     * @param user 用户实体
     * @return 保存后的用户实体
     */
    @Override
    public User save(User user) {
        // 加密密码
        if (user.getPassword() != null) {
            user.setPassword(encryptPassword(user.getUsername(), user.getPassword()));
        }

        user.setCreatedTime(new Date());
        user.setUpdatedTime(new Date());

        return userRepository.save(user);
    }

    /**
     * 更新用户
     * @param user 用户实体
     * @return 更新后的用户实体
     */
    @Override
    public User update(User user) {
        User existingUser = userRepository.findById(user.getId()).orElse(null);
        if (existingUser == null) {
            throw new RuntimeException("用户不存在");
        }

        // 只更新需要更新的字段
        if (user.getUsername() != null) {
            existingUser.setUsername(user.getUsername());
        }

        if (user.getPassword() != null) {
            existingUser.setPassword(encryptPassword(existingUser.getUsername(), user.getPassword()));
        }

        if (user.getName() != null) {
            existingUser.setName(user.getName());
        }

        if (user.getPhone() != null) {
            existingUser.setPhone(user.getPhone());
        }

        if (user.getEmail() != null) {
            existingUser.setEmail(user.getEmail());
        }

        if (user.getRole() != null) {
            existingUser.setRole(user.getRole());
        }

        if (user.getStatus() != null) {
            existingUser.setStatus(user.getStatus());
        }

        existingUser.setUpdatedTime(new Date());

        return userRepository.save(existingUser);
    }

    /**
     * 根据ID删除用户
     * @param id 用户ID
     */
    @Override
    public void deleteById(Long id) {
        userRepository.deleteById(id);
    }

    /**
     * 用户登录
     * @param username 用户名
     * @param password 密码
     * @return 登录成功的用户实体
     */
    @Override
    public User login(String username, String password) {
        // 查找启用状态的用户
        User user = userRepository.findByUsernameAndStatus(username, "启用");
        if (user == null) {
            throw new RuntimeException("用户名或密码错误");
        }

        // 验证密码
        String encryptedPassword = encryptPassword(username, password);
        if (!encryptedPassword.equals(user.getPassword())) {
            throw new RuntimeException("用户名或密码错误");
        }

        return user;
    }

    /**
     * 加密密码
     * @param username 用户名
     * @param password 密码
     * @return 加密后的密码
     */
    private String encryptPassword(String username, String password) {
        // 使用Shiro的SimpleHash进行密码加密
        String algorithmName = "MD5"; // 加密算法
        Object salt = ByteSource.Util.bytes(username); // 盐值，使用用户名
        int hashIterations = 1024; // 加密次数

        SimpleHash hash = new SimpleHash(algorithmName, password, salt, hashIterations);
        return hash.toHex();
    }

}