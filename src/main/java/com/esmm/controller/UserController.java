package com.esmm.controller;

import com.esmm.entity.User;
import com.esmm.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 跳转到用户列表页面
     * @param model 模型
     * @return 用户列表页面
     */
    @GetMapping("/list")
    public String userList(Model model) {
        List<User> userList = userService.findAll();
        model.addAttribute("userList", userList);
        return "user/list"; // 对应的Thymeleaf模板路径
    }

    /**
     * 跳转到用户添加页面
     * @return 用户添加页面
     */
    @GetMapping("/add")
    public String userAdd() {
        return "user/add"; // 对应的Thymeleaf模板路径
    }

    /**
     * 保存用户
     * @param user 用户实体
     * @return 重定向到用户列表页面
     */
    @PostMapping("/save")
    public String userSave(User user) {
        userService.save(user);
        return "redirect:/user/list"; // 重定向到用户列表页面
    }

    /**
     * 跳转到用户编辑页面
     * @param id 用户ID
     * @param model 模型
     * @return 用户编辑页面
     */
    @GetMapping("/edit/{id}")
    public String userEdit(@PathVariable Long id, Model model) {
        User user = userService.findById(id);
        model.addAttribute("user", user);
        return "user/edit"; // 对应的Thymeleaf模板路径
    }

    /**
     * 更新用户
     * @param user 用户实体
     * @return 重定向到用户列表页面
     */
    @PostMapping("/update")
    public String userUpdate(User user) {
        userService.update(user);
        return "redirect:/user/list"; // 重定向到用户列表页面
    }

    /**
     * 删除用户
     * @param id 用户ID
     * @return 重定向到用户列表页面
     */
    @GetMapping("/delete/{id}")
    public String userDelete(@PathVariable Long id) {
        userService.deleteById(id);
        return "redirect:/user/list"; // 重定向到用户列表页面
    }

    /**
     * 跳转到用户登录页面
     * @return 用户登录页面
     */
    @GetMapping("/login")
    public String userLogin() {
        return "user/login"; // 对应的Thymeleaf模板路径
    }

    /**
     * 处理用户登录请求
     * @param username 用户名
     * @param password 密码
     * @param model 模型
     * @return 重定向到首页或登录页面
     */
    @PostMapping("/login")
    public String userLogin(@RequestParam String username, @RequestParam String password, Model model) {
        try {
            User user = userService.login(username, password);
            // 登录成功，将用户信息放入Session
            model.addAttribute("user", user);
            return "redirect:/index"; // 重定向到首页
        } catch (RuntimeException e) {
            // 登录失败，返回登录页面并显示错误信息
            model.addAttribute("error", e.getMessage());
            return "user/login"; // 对应的Thymeleaf模板路径
        }
    }

    /**
     * 处理用户退出请求
     * @return 重定向到登录页面
     */
    @GetMapping("/logout")
    public String userLogout() {
        // 清除Session中的用户信息
        // TODO: 实现清除Session的逻辑
        return "redirect:/user/login"; // 重定向到登录页面
    }

}