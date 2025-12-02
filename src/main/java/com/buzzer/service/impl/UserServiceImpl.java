package com.buzzer.service.impl;

import com.buzzer.entity.User;
import com.buzzer.repository.UserRepository;
import com.buzzer.service.UserService;
import org.apache.commons.lang3.StringUtils;
import org.apache.shiro.crypto.hash.SimpleHash;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    @Override
    public User findById(Long id) {
        return userRepository.findById(id).orElse(null);
    }

    @Override
    public User findByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    @Override
    public User findByPhone(String phone) {
        return userRepository.findByPhone(phone);
    }

    @Override
    public User save(User user) {
        // 如果是新用户且密码未加密，则进行加密
        if (user.getId() == null && StringUtils.isNotBlank(user.getPassword())) {
            user.setPassword(encryptPassword(user.getUsername(), user.getPassword()));
        }
        return userRepository.save(user);
    }

    @Override
    public void deleteById(Long id) {
        userRepository.deleteById(id);
    }

    @Override
    public List<User> findAll() {
        return userRepository.findAll();
    }

    @Override
    public User login(String username, String password) {
        User user = userRepository.findByUsername(username);
        if (user != null && user.getStatus() == 1) {
            String encryptedPassword = encryptPassword(username, password);
            if (encryptedPassword.equals(user.getPassword())) {
                return user;
            }
        }
        return null;
    }

    /**
     * 加密密码
     * @param username 用户名
     * @param password 原始密码
     * @return 加密后的密码
     */
    private String encryptPassword(String username, String password) {
        String hashAlgorithmName = "MD5";
        Object credentials = password;
        Object salt = ByteSource.Util.bytes(username);
        int hashIterations = 1024;

        SimpleHash hash = new SimpleHash(hashAlgorithmName, credentials, salt, hashIterations);
        return hash.toHex();
    }

}