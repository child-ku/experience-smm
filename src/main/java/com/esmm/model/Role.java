package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.List;

/**
 * 角色实体类
 */
@Data
@Entity
@Table(name = "sys_role")
public class Role {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 角色名称 */
    private String name;

    /** 角色标识 */
    private String code;

    /** 角色描述 */
    private String description;

    /** 拥有该角色的用户 */
    @ManyToMany(mappedBy = "roles", fetch = FetchType.LAZY)
    private List<User> users;

    /** 角色权限 */
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name = "sys_role_permission",
            joinColumns = {@JoinColumn(name = "role_id")},
            inverseJoinColumns = {@JoinColumn(name = "permission_id")})
    private List<Permission> permissions;
}