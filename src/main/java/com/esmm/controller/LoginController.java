package com.esmm.controller;

import com.esmm.model.User;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authc.AuthenticationException;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletRequest;

/**
 * 登录控制器
 */
@Controller
public class LoginController {

    /**
     * 跳转到登录页面
     */
    @GetMapping("/login")
    public String login() {
        return "login";
    }

    /**
     * 登录验证
     */
    @PostMapping("/loginCheck")
    public String loginCheck(String username, String password, Boolean rememberMe, Model model) {
        // 获取Subject
        Subject subject = SecurityUtils.getSubject();
        
        // 创建token
        UsernamePasswordToken token = new UsernamePasswordToken(username, password);
        if (rememberMe != null) {
            token.setRememberMe(rememberMe);
        }
        
        try {
            // 登录认证
            subject.login(token);
            
            // 获取登录用户信息
            User user = (User) subject.getPrincipal();
            
            // 将用户信息存入session
            SecurityUtils.getSubject().getSession().setAttribute("user", user);
            
            // 登录成功，跳转到首页
            return "redirect:/index";
        } catch (AuthenticationException e) {
            // 登录失败
            model.addAttribute("error", "用户名或密码错误");
            return "login";
        }
    }

    /**
     * 跳转到首页
     */
    @RequestMapping("/index")
    public String index(Model model) {
        // 获取登录用户信息
        User user = (User) SecurityUtils.getSubject().getPrincipal();
        if (user != null) {
            model.addAttribute("user", user);
        }
        return "index";
    }

    /**
     * 登出
     */
    @RequestMapping("/logout")
    public String logout() {
        SecurityUtils.getSubject().logout();
        return "redirect:/login";
    }

    /**
     * 未授权页面
     */
    @RequestMapping("/unauthorized")
    public String unauthorized(HttpServletRequest request, Model model) {
        model.addAttribute("error", "您没有权限访问该页面");
        return "error";
    }

    /**
     * 错误页面
     */
    @RequestMapping("/error")
    public String error(HttpServletRequest request, Model model) {
        String errorMsg = (String) request.getAttribute("errorMsg");
        if (errorMsg == null) {
            errorMsg = "系统发生错误";
        }
        model.addAttribute("error", errorMsg);
        return "error";
    }
}