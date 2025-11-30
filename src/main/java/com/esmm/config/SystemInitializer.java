package com.esmm.config;

import com.esmm.entity.User;
import com.esmm.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

@Component
public class SystemInitializer implements ApplicationRunner {

    @Autowired
    private UserService userService;

    @Override
    public void run(ApplicationArguments args) throws Exception {
        // 初始化管理员账号
        User admin = userService.findByUsername("admin");
        if (admin == null) {
            admin = new User();
            admin.setUsername("admin");
            admin.setPassword("admin");
            admin.setName("系统管理员");
            admin.setDepartment("人力资源部");
            admin.setPosition("部长");
            admin.setRole("ADMIN");
            userService.save(admin);
        }

        // 初始化HR账号
        User hr = userService.findByUsername("hr");
        if (hr == null) {
            hr = new User();
            hr.setUsername("hr");
            hr.setPassword("hr");
            hr.setName("人力资源专员");
            hr.setDepartment("人力资源部");
            hr.setPosition("专员");
            hr.setRole("HR");
            userService.save(hr);
        }

        // 初始化员工账号
        User employee = userService.findByUsername("employee");
        if (employee == null) {
            employee = new User();
            employee.setUsername("employee");
            employee.setPassword("employee");
            employee.setName("普通员工");
            employee.setDepartment("技术部");
            employee.setPosition("工程师");
            employee.setRole("EMPLOYEE");
            userService.save(employee);
        }
    }
}
