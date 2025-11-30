package com.essm.service;

import com.essm.entity.Role;
import com.essm.repository.RoleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class RoleService {
    
    @Autowired
    private RoleRepository roleRepository;
    
    public Role save(Role role) {
        return roleRepository.save(role);
    }
    
    public Optional<Role> findById(Long id) {
        return roleRepository.findById(id);
    }
    
    public Optional<Role> findByRoleName(String roleName) {
        return roleRepository.findByRoleName(roleName);
    }
    
    public List<Role> findAll() {
        return roleRepository.findAll();
    }
    
    public Page<Role> findAll(Pageable pageable) {
        return roleRepository.findAll(pageable);
    }
    
    public void deleteById(Long id) {
        roleRepository.deleteById(id);
    }
    
    public boolean existsByRoleName(String roleName) {
        return roleRepository.existsByRoleName(roleName);
    }
    
    public List<Role> findByKeyword(String keyword) {
        return roleRepository.findByKeyword(keyword);
    }
}