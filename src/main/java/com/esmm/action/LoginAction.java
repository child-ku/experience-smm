package com.esmm.action;

import com.esmm.entity.User;
import com.esmm.service.UserService;
import com.opensymphony.xwork2.ActionSupport;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.springframework.beans.factory.annotation.Autowired;

/**
 * 登录Action
 */
public class LoginAction extends ActionSupport {
    
    private static final long serialVersionUID = 1L;
    
    private String username;
    private String password;
    private String message;
    
    @Autowired
    private UserService userService;
    
    /**
     * 登录方法
     */
    public String login() {
        try {
            // 使用Shiro进行身份验证
            Subject subject = SecurityUtils.getSubject();
            UsernamePasswordToken token = new UsernamePasswordToken(username, password);
            subject.login(token);
            
            // 获取当前登录用户信息
            User user = userService.findByUsername(username);
            subject.getSession().setAttribute("currentUser", user);
            
            return SUCCESS;
        } catch (Exception e) {
            e.printStackTrace();
            message = "用户名或密码错误";
            return INPUT;
        }
    }
    
    /**
     * 登出方法
     */
    public String logout() {
        Subject subject = SecurityUtils.getSubject();
        subject.logout();
        return SUCCESS;
    }
    
    /**
     * 跳转到登录页面
     */
    public String toLogin() {
        return INPUT;
    }
    
    // getter and setter
    public String getUsername() {
        return username;
    }
    public void setUsername(String username) {
        this.username = username;
    }
    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public String getMessage() {
        return message;
    }
    public void setMessage(String message) {
        this.message = message;
    }
}