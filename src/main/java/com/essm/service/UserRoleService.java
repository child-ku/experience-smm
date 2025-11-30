package com.essm.service;

import com.essm.entity.UserRole;
import com.essm.repository.UserRoleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserRoleService {
    
    @Autowired
    private UserRoleRepository userRoleRepository;
    
    public UserRole save(UserRole userRole) {
        return userRoleRepository.save(userRole);
    }
    
    public List<UserRole> findByUserId(Long userId) {
        return userRoleRepository.findByUserId(userId);
    }
    
    public List<UserRole> findByRoleId(Long roleId) {
        return userRoleRepository.findByRoleId(roleId);
    }
    
    public void deleteById(Long id) {
        userRoleRepository.deleteById(id);
    }
    
    public void deleteByUserId(Long userId) {
        userRoleRepository.deleteByUserId(userId);
    }
    
    public void deleteByRoleId(Long roleId) {
        userRoleRepository.deleteByRoleId(roleId);
    }
}