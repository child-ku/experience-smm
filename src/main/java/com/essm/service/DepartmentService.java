package com.essm.service;

import com.essm.entity.Department;

import java.util.List;

public interface DepartmentService {
    List<Department> findAll();
    Department findById(Integer id);
    boolean save(Department department);
    boolean update(Department department);
    boolean delete(Integer id);
}
