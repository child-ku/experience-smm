package com.esmm.config;

import com.esmm.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

/**
 * 数据初始化类
 * 系统启动时自动执行
 */
@Component
public class DataInitializer implements ApplicationRunner {

    @Autowired
    private UserService userService;

    @Override
    public void run(ApplicationArguments args) throws Exception {
        // 初始化管理员账号
        userService.initAdminUser();
        
        System.out.println("系统数据初始化完成！");
    }
}