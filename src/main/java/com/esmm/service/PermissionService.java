package com.esmm.service;

import com.esmm.entity.Permission;

import java.util.List;

/**
 * 权限Service接口
 */
public interface PermissionService {
    
    /**
     * 根据权限编码查询权限
     */
    Permission findByPermissionCode(String permissionCode);
    
    /**
     * 保存权限
     */
    void save(Permission permission);
    
    /**
     * 更新权限
     */
    void update(Permission permission);
    
    /**
     * 删除权限
     */
    void delete(Long id);
    
    /**
     * 根据ID查询权限
     */
    Permission findById(Long id);
    
    /**
     * 查询所有菜单权限
     */
    List<Permission> findAllMenus();
    
    /**
     * 根据用户ID查询权限列表
     */
    List<Permission> findByUserId(Long userId);
}