package com.esmm.action;

import com.esmm.entity.User;
import com.esmm.service.UserService;
import com.opensymphony.xwork2.ActionSupport;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.List;

/**
 * 用户管理Action
 */
public class UserAction extends ActionSupport {
    
    private static final long serialVersionUID = 1L;
    
    private User user;
    private List<User> userList;
    private Long id;
    private String message;
    
    @Autowired
    private UserService userService;
    
    /**
     * 列表页面
     */
    public String list() {
        // 实际应用中应该使用分页查询
        // 这里简化处理，查询所有用户
        userList = (List<User>) userService.findAll();
        return SUCCESS;
    }
    
    /**
     * 添加页面
     */
    public String toAdd() {
        return SUCCESS;
    }
    
    /**
     * 添加用户
     */
    public String add() {
        try {
            if (userService.existsByUsername(user.getUsername())) {
                message = "用户名已存在";
                return INPUT;
            }
            userService.save(user);
            return SUCCESS;
        } catch (Exception e) {
            e.printStackTrace();
            message = "添加用户失败";
            return INPUT;
        }
    }
    
    /**
     * 编辑页面
     */
    public String toEdit() {
        user = userService.findById(id);
        return SUCCESS;
    }
    
    /**
     * 更新用户
     */
    public String update() {
        try {
            userService.update(user);
            return SUCCESS;
        } catch (Exception e) {
            e.printStackTrace();
            message = "更新用户失败";
            return INPUT;
        }
    }
    
    /**
     * 删除用户
     */
    public String delete() {
        try {
            userService.delete(id);
            return SUCCESS;
        } catch (Exception e) {
            e.printStackTrace();
            message = "删除用户失败";
            return INPUT;
        }
    }
    
    // getter and setter
    public User getUser() {
        return user;
    }
    public void setUser(User user) {
        this.user = user;
    }
    public List<User> getUserList() {
        return userList;
    }
    public void setUserList(List<User> userList) {
        this.userList = userList;
    }
    public Long getId() {
        return id;
    }
    public void setId(Long id) {
        this.id = id;
    }
    public String getMessage() {
        return message;
    }
    public void setMessage(String message) {
        this.message = message;
    }
}