package com.hazard.config;

import com.hazard.entity.User;
import com.hazard.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private UserService userService;

    @Override
    public void run(String... args) throws Exception {
        // 创建管理员账号
        User admin = userService.findByUsername("admin");
        if (admin == null) {
            admin = new User();
            admin.setUsername("admin");
            admin.setPassword("admin"); // 实际项目中应该加密
            admin.setRealName("系统管理员");
            admin.setEmail("admin@example.com");
            admin.setPhone("13800138000");
            admin.setStatus(1); // 启用
            userService.save(admin);
            System.out.println("管理员账号创建成功: admin/admin");
        }
    }
}
