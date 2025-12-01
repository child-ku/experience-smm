package com.esmm.dao;

import com.esmm.entity.Permission;

/**
 * 权限DAO接口
 */
public interface PermissionDao extends BaseDao<Permission, Long> {
    
    /**
     * 根据权限编码查询权限
     */
    Permission findByPermissionCode(String permissionCode);
    
    /**
     * 查询所有菜单权限
     */
    java.util.List<Permission> findAllMenus();
    
    /**
     * 根据用户ID查询权限列表
     */
    java.util.List<Permission> findByUserId(Long userId);
}