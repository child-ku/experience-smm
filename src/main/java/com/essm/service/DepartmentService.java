package com.essm.service;

import com.essm.entity.Department;
import com.essm.repository.DepartmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class DepartmentService {
    
    @Autowired
    private DepartmentRepository departmentRepository;
    
    public Department save(Department department) {
        return departmentRepository.save(department);
    }
    
    public Optional<Department> findById(Long id) {
        return departmentRepository.findById(id);
    }
    
    public Optional<Department> findByDeptCode(String deptCode) {
        return departmentRepository.findByDeptCode(deptCode);
    }
    
    public List<Department> findAll() {
        return departmentRepository.findAll();
    }
    
    public Page<Department> findAll(Pageable pageable) {
        return departmentRepository.findAll(pageable);
    }
    
    public void deleteById(Long id) {
        departmentRepository.deleteById(id);
    }
    
    public boolean existsByDeptCode(String deptCode) {
        return departmentRepository.existsByDeptCode(deptCode);
    }
    
    public List<Department> findByParentId(Long parentId) {
        return departmentRepository.findByParentId(parentId);
    }
    
    public List<Department> findByKeyword(String keyword) {
        return departmentRepository.findByKeyword(keyword);
    }
    
    public List<Department> findActiveDepartmentsOrderBySortOrder() {
        return departmentRepository.findActiveDepartmentsOrderBySortOrder();
    }
    
    public long countByParentId(Long parentId) {
        return departmentRepository.countByParentId(parentId);
    }
}