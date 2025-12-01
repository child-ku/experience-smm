package com.esmm.dao.impl;

import com.esmm.dao.PermissionDao;
import com.esmm.entity.Permission;
import org.springframework.stereotype.Repository;

/**
 * 权限DAO实现类
 */
@Repository
public class PermissionDaoImpl extends BaseDaoImpl<Permission, Long> implements PermissionDao {
    
    @Override
    public Permission findByPermissionCode(String permissionCode) {
        String hql = "from Permission where permissionCode = ? and status = 1";
        java.util.List<Permission> list = findByHql(hql, permissionCode);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<Permission> findAllMenus() {
        String hql = "from Permission where type = 1 and status = 1 order by sort asc";
        return findByHql(hql);
    }
    
    @Override
    public java.util.List<Permission> findByUserId(Long userId) {
        String hql = "select distinct p from Permission p " +
                    "join p.roles r " +
                    "join r.users u " +
                    "where u.id = ? and p.status = 1";
        return findByHql(hql, userId);
    }
}