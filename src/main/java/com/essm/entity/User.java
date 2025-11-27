package com.essm.entity;

import lombok.Data;

@Data
public class User {
    private Integer id;
    private String username;
    private String password;
    private String realName;
    private String email;
    private String phone;
    private Integer departmentId;
    private String role;
    private Integer status;
    
    // 关联部门信息
    private Department department;
}