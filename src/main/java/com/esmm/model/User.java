package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;
import java.util.List;

/**
 * 用户实体类
 */
@Data
@Entity
@Table(name = "sys_user")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 用户名 */
    private String username;

    /** 密码 */
    private String password;

    /** 真实姓名 */
    private String realName;

    /** 手机号 */
    private String phone;

    /** 邮箱 */
    private String email;

    /** 用户类型 */
    @Enumerated(EnumType.STRING)
    private UserType userType;

    /** 用户状态 */
    @Enumerated(EnumType.STRING)
    private UserStatus status;

    /** 创建时间 */
    private Date createTime;

    /** 最后登录时间 */
    private Date lastLoginTime;

    /** 用户角色 */
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name = "sys_user_role",
            joinColumns = {@JoinColumn(name = "user_id")},
            inverseJoinColumns = {@JoinColumn(name = "role_id")})
    private List<Role> roles;

    /** 用户类型枚举 */
    public enum UserType {
        ADMIN, TECHNICIAN, RESEARCHER, NORMAL
    }

    /** 用户状态枚举 */
    public enum UserStatus {
        ACTIVE, LOCKED, DISABLED
    }
}