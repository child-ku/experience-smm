package com.esmm.service.impl;

import com.esmm.dao.RoleDao;
import com.esmm.entity.Role;
import com.esmm.service.RoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 角色Service实现类
 */
@Service
@Transactional
public class RoleServiceImpl implements RoleService {
    
    @Autowired
    private RoleDao roleDao;
    
    @Override
    @Transactional(readOnly = true)
    public Role findByRoleName(String roleName) {
        return roleDao.findByRoleName(roleName);
    }
    
    @Override
    public void save(Role role) {
        roleDao.save(role);
    }
    
    @Override
    public void update(Role role) {
        roleDao.update(role);
    }
    
    @Override
    public void delete(Long id) {
        Role role = roleDao.findById(id);
        if (role != null) {
            role.setStatus(0); // 软删除
            roleDao.update(role);
        }
    }
    
    @Override
    @Transactional(readOnly = true)
    public Role findById(Long id) {
        return roleDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Role> findAllEnabled() {
        return roleDao.findAllEnabled();
    }
}