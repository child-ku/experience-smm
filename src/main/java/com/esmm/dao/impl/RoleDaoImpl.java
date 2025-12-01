package com.esmm.dao.impl;

import com.esmm.dao.RoleDao;
import com.esmm.entity.Role;
import org.springframework.stereotype.Repository;

/**
 * 角色DAO实现类
 */
@Repository
public class RoleDaoImpl extends BaseDaoImpl<Role, Long> implements RoleDao {
    
    @Override
    public Role findByRoleName(String roleName) {
        String hql = "from Role where roleName = ? and status = 1";
        java.util.List<Role> list = findByHql(hql, roleName);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<Role> findAllEnabled() {
        String hql = "from Role where status = 1";
        return findByHql(hql);
    }
}