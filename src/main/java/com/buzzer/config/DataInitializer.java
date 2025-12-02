package com.buzzer.config;

import com.buzzer.entity.User;
import com.buzzer.service.UserService;
import org.apache.shiro.crypto.hash.SimpleHash;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private UserService userService;

    @Override
    public void run(String... args) throws Exception {
        // 初始化管理员用户
        initAdminUser();
    }

    /**
     * 初始化管理员用户
     */
    private void initAdminUser() {
        // 检查管理员用户是否已存在
        User adminUser = userService.findByUsername("admin");
        if (adminUser == null) {
            // 创建管理员用户
            User user = new User();
            user.setUsername("admin");
            user.setRealName("系统管理员");
            user.setPhone("13800138000");
            user.setEmail("admin@example.com");
            user.setStatus(1); // 启用状态

            // 加密密码
            String hashAlgorithmName = "MD5";
            Object credentials = "admin";
            Object salt = ByteSource.Util.bytes(user.getUsername());
            int hashIterations = 1024;

            SimpleHash hash = new SimpleHash(hashAlgorithmName, credentials, salt, hashIterations);
            user.setPassword(hash.toHex());

            // 保存管理员用户
            userService.save(user);
            System.out.println("管理员用户初始化成功！用户名：admin，密码：admin");
        } else {
            System.out.println("管理员用户已存在，无需初始化");
        }
    }

}