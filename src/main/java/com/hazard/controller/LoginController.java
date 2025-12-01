package com.hazard.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @GetMapping("/login")
    public String loginPage() {
        return "login"; // 对应login.jsp页面
    }

    @PostMapping("/login")
    public String login(@RequestParam String username, @RequestParam String password,
                         HttpSession session) {
        // 这里应该使用Shiro进行认证，现在先简单处理
        if ("admin".equals(username) && "admin".equals(password)) {
            session.setAttribute("user", username);
            return "redirect:/index"; // 登录成功跳转到首页
        } else {
            return "redirect:/login?error=true"; // 登录失败跳回登录页
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login"; // 退出登录跳回登录页
    }

    @GetMapping("/index")
    public String index() {
        return "index"; // 对应index.jsp页面
    }

    @GetMapping("/unauthorized")
    public String unauthorized() {
        return "unauthorized"; // 对应unauthorized.jsp页面
    }
}
