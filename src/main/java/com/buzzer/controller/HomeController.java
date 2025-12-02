package com.buzzer.controller;

import com.buzzer.entity.User;
import com.buzzer.service.UserService;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class HomeController {

    @Autowired
    private UserService userService;

    /**
     * 跳转到登录页面
     */
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    /**
     * 处理用户登录请求
     */
    @PostMapping("/doLogin")
    public String doLogin(@RequestParam String username,
                           @RequestParam String password,
                           Model model,
                           HttpSession session) {
        try {
            // 获取Subject对象
            Subject subject = SecurityUtils.getSubject();
            // 创建UsernamePasswordToken对象
            UsernamePasswordToken token = new UsernamePasswordToken(username, password);
            // 执行登录
            subject.login(token);

            // 获取当前登录用户
            User user = (User) subject.getPrincipal();
            // 将用户信息存入session
            session.setAttribute("currentUser", user);

            // 登录成功，跳转到首页
            return "redirect:/index";
        } catch (Exception e) {
            // 登录失败，返回登录页面并显示错误信息
            model.addAttribute("error", "用户名或密码错误");
            return "login";
        }
    }

    /**
     * 跳转到首页
     */
    @GetMapping("/index")
    public String indexPage(Model model, HttpSession session) {
        // 获取当前登录用户
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            // 如果用户未登录，跳转到登录页面
            return "redirect:/login";
        }
        model.addAttribute("currentUser", user);
        return "index";
    }

    /**
     * 处理用户退出登录请求
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // 获取Subject对象
        Subject subject = SecurityUtils.getSubject();
        // 执行退出登录
        subject.logout();
        // 清除session中的用户信息
        session.invalidate();
        // 跳转到登录页面
        return "redirect:/login";
    }

    /**
     * 跳转到未授权页面
     */
    @GetMapping("/unauthorized")
    public String unauthorizedPage() {
        return "unauthorized";
    }

}