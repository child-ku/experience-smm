package com.esmm.service;

import com.esmm.entity.Role;

import java.util.List;

/**
 * 角色Service接口
 */
public interface RoleService {
    
    /**
     * 根据角色名称查询角色
     */
    Role findByRoleName(String roleName);
    
    /**
     * 保存角色
     */
    void save(Role role);
    
    /**
     * 更新角色
     */
    void update(Role role);
    
    /**
     * 删除角色
     */
    void delete(Long id);
    
    /**
     * 根据ID查询角色
     */
    Role findById(Long id);
    
    /**
     * 查询所有启用的角色
     */
    List<Role> findAllEnabled();
}