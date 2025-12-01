package com.esmm.dao;

import com.esmm.entity.Role;

/**
 * 角色DAO接口
 */
public interface RoleDao extends BaseDao<Role, Long> {
    
    /**
     * 根据角色名称查询角色
     */
    Role findByRoleName(String roleName);
    
    /**
     * 查询所有启用的角色
     */
    java.util.List<Role> findAllEnabled();
}