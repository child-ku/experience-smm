package com.esmm.service.impl;

import com.esmm.model.User;
import com.esmm.repository.UserRepository;
import com.esmm.service.UserService;
import org.apache.shiro.crypto.hash.SimpleHash;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.Date;
import java.util.List;
import java.util.Optional;

/**
 * 用户管理服务实现类
 */
@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    // 密码加密算法
    private static final String ALGORITHM_NAME = "MD5";
    // 加密次数
    private static final int HASH_ITERATIONS = 1024;

    @Override
    public User save(User user) {
        if (user.getId() == null) {
            // 新增用户时加密密码
            user.setPassword(encryptPassword(user.getUsername(), user.getPassword()));
            user.setCreateTime(new Date());
            user.setStatus(User.UserStatus.ACTIVE);
        }
        return userRepository.save(user);
    }

    @Override
    @Transactional(readOnly = true)
    public User findById(Long id) {
        Optional<User> optional = userRepository.findById(id);
        return optional.orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public User findByUsername(String username) {
        Optional<User> optional = userRepository.findByUsername(username);
        return optional.orElse(null);
    }

    @Override
    public void deleteById(Long id) {
        userRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> findAll() {
        return userRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> findByUserType(User.UserType userType) {
        return (List<User>) userRepository.findByUserType(userType);
    }

    @Override
    public void updateStatus(Long id, User.UserStatus status) {
        User user = findById(id);
        if (user != null) {
            user.setStatus(status);
            userRepository.save(user);
        }
    }

    @Override
    public void changePassword(Long id, String newPassword) {
        User user = findById(id);
        if (user != null) {
            user.setPassword(encryptPassword(user.getUsername(), newPassword));
            userRepository.save(user);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public boolean existsByUsername(String username) {
        return userRepository.existsByUsername(username);
    }

    @Override
    public void initAdminUser() {
        // 检查是否已存在admin用户
        if (!existsByUsername("admin")) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setPassword("admin"); // 将在save方法中加密
            admin.setRealName("系统管理员");
            admin.setPhone("13800138000");
            admin.setEmail("admin@esmm.com");
            admin.setUserType(User.UserType.ADMIN);
            admin.setStatus(User.UserStatus.ACTIVE);
            save(admin);
        }
    }

    /**
     * 密码加密
     */
    private String encryptPassword(String username, String password) {
        ByteSource salt = ByteSource.Util.bytes(username);
        SimpleHash hash = new SimpleHash(ALGORITHM_NAME, password, salt, HASH_ITERATIONS);
        return hash.toHex();
    }

    /**
     * 验证密码
     */
    public boolean verifyPassword(String username, String password, String encryptedPassword) {
        String newEncryptedPassword = encryptPassword(username, password);
        return newEncryptedPassword.equals(encryptedPassword);
    }

    /**
     * 更新最后登录时间
     */
    @Override
    public void updateLastLoginTime(Long id) {
        User user = findById(id);
        if (user != null) {
            user.setLastLoginTime(new Date());
            userRepository.save(user);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public Page<User> findByCondition(Map<String, Object> condition, Pageable pageable) {
        Specification<User> spec = (root, query, cb) -> {
            javax.persistence.criteria.Predicate predicate = cb.conjunction();
            
            // 用户名查询
            if (condition.containsKey("username") && StringUtils.hasText((String) condition.get("username"))) {
                predicate.getExpressions().add(
                    cb.like(root.get("username"), "%" + condition.get("username") + "%")
                );
            }
            
            // 真实姓名查询
            if (condition.containsKey("realName") && StringUtils.hasText((String) condition.get("realName"))) {
                predicate.getExpressions().add(
                    cb.like(root.get("realName"), "%" + condition.get("realName") + "%")
                );
            }
            
            // 用户类型查询
            if (condition.containsKey("userType") && condition.get("userType") instanceof User.UserType) {
                predicate.getExpressions().add(
                    cb.equal(root.get("userType"), condition.get("userType"))
                );
            }
            
            // 用户状态查询
            if (condition.containsKey("status") && condition.get("status") instanceof User.UserStatus) {
                predicate.getExpressions().add(
                    cb.equal(root.get("status"), condition.get("status"))
                );
            }
            
            return predicate;
        };
        
        return userRepository.findAll(spec, pageable);
    }
}