package com.esmm.service.impl;

import com.esmm.dao.PermissionDao;
import com.esmm.entity.Permission;
import com.esmm.service.PermissionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 权限Service实现类
 */
@Service
@Transactional
public class PermissionServiceImpl implements PermissionService {
    
    @Autowired
    private PermissionDao permissionDao;
    
    @Override
    @Transactional(readOnly = true)
    public Permission findByPermissionCode(String permissionCode) {
        return permissionDao.findByPermissionCode(permissionCode);
    }
    
    @Override
    public void save(Permission permission) {
        permissionDao.save(permission);
    }
    
    @Override
    public void update(Permission permission) {
        permissionDao.update(permission);
    }
    
    @Override
    public void delete(Long id) {
        Permission permission = permissionDao.findById(id);
        if (permission != null) {
            permission.setStatus(0); // 软删除
            permissionDao.update(permission);
        }
    }
    
    @Override
    @Transactional(readOnly = true)
    public Permission findById(Long id) {
        return permissionDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Permission> findAllMenus() {
        return permissionDao.findAllMenus();
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Permission> findByUserId(Long userId) {
        return permissionDao.findByUserId(userId);
    }
}