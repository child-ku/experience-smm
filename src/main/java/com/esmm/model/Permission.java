package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.List;

/**
 * 权限实体类
 */
@Data
@Entity
@Table(name = "sys_permission")
public class Permission {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 权限名称 */
    private String name;

    /** 权限标识 */
    private String code;

    /** 权限描述 */
    private String description;

    /** 权限类型 */
    @Enumerated(EnumType.STRING)
    private PermissionType type;

    /** 请求路径 */
    private String url;

    /** 图标 */
    private String icon;

    /** 排序 */
    private Integer sort;

    /** 父级权限 */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_id")
    private Permission parent;

    /** 子权限 */
    @OneToMany(mappedBy = "parent", fetch = FetchType.LAZY)
    private List<Permission> children;

    /** 拥有该权限的角色 */
    @ManyToMany(mappedBy = "permissions", fetch = FetchType.LAZY)
    private List<Role> roles;

    /** 权限类型枚举 */
    public enum PermissionType {
        MENU, BUTTON, API
    }
}