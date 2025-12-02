package com.esmm.controller;

import com.esmm.model.User;
import com.esmm.service.UserService;
import org.apache.shiro.authz.annotation.RequiresPermissions;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 用户管理控制器
 */
@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 用户列表页面
     */
    @GetMapping("/list")
    @RequiresPermissions("user:view")
    public String list(Model model) {
        model.addAttribute("userTypes", User.UserType.values());
        model.addAttribute("userStatuses", User.UserStatus.values());
        return "user/list";
    }

    /**
     * 获取用户列表数据
     */
    @GetMapping("/dataList")
    @RequiresPermissions("user:view")
    @ResponseBody
    public Map<String, Object> dataList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int limit,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String realName,
            @RequestParam(required = false) String userType,
            @RequestParam(required = false) String status) {

        // 构建查询条件
        Map<String, Object> condition = new HashMap<>();
        if (username != null && !username.isEmpty()) {
            condition.put("username", username);
        }
        if (realName != null && !realName.isEmpty()) {
            condition.put("realName", realName);
        }
        if (userType != null && !userType.isEmpty()) {
            condition.put("userType", User.UserType.valueOf(userType));
        }
        if (status != null && !status.isEmpty()) {
            condition.put("status", User.UserStatus.valueOf(status));
        }

        // 分页查询
        Pageable pageable = PageRequest.of(page - 1, limit);
        Page<User> pageData = userService.findByCondition(condition, pageable);

        // 构建返回结果
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "");
        result.put("count", pageData.getTotalElements());
        result.put("data", pageData.getContent());

        return result;
    }

    /**
     * 新增用户页面
     */
    @GetMapping("/add")
    @RequiresPermissions("user:add")
    public String add(Model model) {
        model.addAttribute("userTypes", User.UserType.values());
        return "user/add";
    }

    /**
     * 保存用户信息
     */
    @PostMapping("/save")
    @RequiresPermissions({"user:add", "user:edit"})
    @ResponseBody
    public Map<String, Object> save(User user) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 检查用户名是否已存在
            if (user.getId() == null && userService.existsByUsername(user.getUsername())) {
                result.put("code", 1);
                result.put("msg", "用户名已存在");
                return result;
            }
            
            userService.save(user);
            result.put("code", 0);
            result.put("msg", "保存成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "保存失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 编辑用户页面
     */
    @GetMapping("/edit/{id}")
    @RequiresPermissions("user:edit")
    public String edit(@PathVariable Long id, Model model) {
        User user = userService.findById(id);
        model.addAttribute("user", user);
        model.addAttribute("userTypes", User.UserType.values());
        return "user/edit";
    }

    /**
     * 删除用户
     */
    @PostMapping("/delete")
    @RequiresPermissions("user:delete")
    @ResponseBody
    public Map<String, Object> delete(@RequestParam Long id) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 不允许删除admin用户
            User user = userService.findById(id);
            if (user != null && "admin".equals(user.getUsername())) {
                result.put("code", 1);
                result.put("msg", "管理员用户不允许删除");
                return result;
            }
            
            userService.deleteById(id);
            result.put("code", 0);
            result.put("msg", "删除成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "删除失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 查看用户详情
     */
    @GetMapping("/detail/{id}")
    @RequiresPermissions("user:view")
    public String detail(@PathVariable Long id, Model model) {
        User user = userService.findById(id);
        model.addAttribute("user", user);
        return "user/detail";
    }

    /**
     * 更新用户状态
     */
    @PostMapping("/updateStatus")
    @RequiresPermissions("user:edit")
    @ResponseBody
    public Map<String, Object> updateStatus(@RequestParam Long id, @RequestParam String status) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 不允许禁用admin用户
            User user = userService.findById(id);
            if (user != null && "admin".equals(user.getUsername()) && User.UserStatus.INACTIVE.name().equals(status)) {
                result.put("code", 1);
                result.put("msg", "管理员用户不允许禁用");
                return result;
            }
            
            userService.updateStatus(id, User.UserStatus.valueOf(status));
            result.put("code", 0);
            result.put("msg", "更新成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "更新失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 修改密码页面
     */
    @GetMapping("/changePassword/{id}")
    @RequiresPermissions("user:edit")
    public String changePassword(@PathVariable Long id, Model model) {
        model.addAttribute("userId", id);
        return "user/changePassword";
    }

    /**
     * 保存新密码
     */
    @PostMapping("/savePassword")
    @RequiresPermissions("user:edit")
    @ResponseBody
    public Map<String, Object> savePassword(@RequestParam Long userId, @RequestParam String newPassword) {
        Map<String, Object> result = new HashMap<>();
        try {
            userService.changePassword(userId, newPassword);
            result.put("code", 0);
            result.put("msg", "密码修改成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "密码修改失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 个人密码修改页面
     */
    @GetMapping("/personal/changePassword")
    public String personalChangePassword() {
        return "user/personalChangePassword";
    }
}