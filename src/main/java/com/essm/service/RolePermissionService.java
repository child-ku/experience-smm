package com.essm.service;

import com.essm.entity.RolePermission;
import com.essm.repository.RolePermissionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class RolePermissionService {
    
    @Autowired
    private RolePermissionRepository rolePermissionRepository;
    
    public RolePermission save(RolePermission rolePermission) {
        return rolePermissionRepository.save(rolePermission);
    }
    
    public List<RolePermission> findByRoleId(Long roleId) {
        return rolePermissionRepository.findByRoleId(roleId);
    }
    
    public List<RolePermission> findByPermissionId(Long permissionId) {
        return rolePermissionRepository.findByPermissionId(permissionId);
    }
    
    public void deleteById(Long id) {
        rolePermissionRepository.deleteById(id);
    }
    
    public void deleteByRoleId(Long roleId) {
        rolePermissionRepository.deleteByRoleId(roleId);
    }
    
    public void deleteByPermissionId(Long permissionId) {
        rolePermissionRepository.deleteByPermissionId(permissionId);
    }
}