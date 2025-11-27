package com.essm.service.impl;

import com.essm.entity.Department;
import com.essm.mapper.DepartmentMapper;
import com.essm.service.DepartmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DepartmentServiceImpl implements DepartmentService {

    @Autowired
    private DepartmentMapper departmentMapper;

    @Override
    public List<Department> findAll() {
        return departmentMapper.findAll();
    }

    @Override
    public Department findById(Integer id) {
        return departmentMapper.findById(id);
    }

    @Override
    public boolean save(Department department) {
        return departmentMapper.insert(department) > 0;
    }

    @Override
    public boolean update(Department department) {
        return departmentMapper.update(department) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return departmentMapper.delete(id) > 0;
    }
}
