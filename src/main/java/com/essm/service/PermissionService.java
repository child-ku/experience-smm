package com.essm.service;

import com.essm.entity.Permission;
import com.essm.repository.PermissionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class PermissionService {
    
    @Autowired
    private PermissionRepository permissionRepository;
    
    public Permission save(Permission permission) {
        return permissionRepository.save(permission);
    }
    
    public Optional<Permission> findById(Long id) {
        return permissionRepository.findById(id);
    }
    
    public Optional<Permission> findByPermissionName(String permissionName) {
        return permissionRepository.findByPermissionName(permissionName);
    }
    
    public List<Permission> findAll() {
        return permissionRepository.findAll();
    }
    
    public Page<Permission> findAll(Pageable pageable) {
        return permissionRepository.findAll(pageable);
    }
    
    public void deleteById(Long id) {
        permissionRepository.deleteById(id);
    }
    
    public boolean existsByPermissionName(String permissionName) {
        return permissionRepository.existsByPermissionName(permissionName);
    }
    
    public List<Permission> findByKeyword(String keyword) {
        return permissionRepository.findByKeyword(keyword);
    }
    
    public List<Permission> findByResourceAndAction(String resource, String action) {
        return permissionRepository.findByResourceAndAction(resource, action);
    }
}