package com.esmm.service.impl;

import com.esmm.dao.UserDao;
import com.esmm.entity.User;
import com.esmm.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * 用户Service实现类
 */
@Service
@Transactional
public class UserServiceImpl implements UserService {
    
    @Autowired
    private UserDao userDao;
    
    @Override
    @Transactional(readOnly = true)
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }
    
    @Override
    public void save(User user) {
        // 可以在这里添加密码加密等逻辑
        userDao.save(user);
    }
    
    @Override
    public void update(User user) {
        userDao.update(user);
    }
    
    @Override
    public void delete(Long id) {
        User user = userDao.findById(id);
        if (user != null) {
            user.setStatus(0); // 软删除
            userDao.update(user);
        }
    }
    
    @Override
    @Transactional(readOnly = true)
    public User findById(Long id) {
        return userDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public boolean existsByUsername(String username) {
        return userDao.existsByUsername(username);
    }
}