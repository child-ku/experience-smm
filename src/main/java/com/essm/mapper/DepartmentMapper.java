package com.essm.mapper;

import com.essm.entity.Department;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface DepartmentMapper {
    List<Department> findAll();
    Department findById(Integer id);
    int insert(Department department);
    int update(Department department);
    int delete(Integer id);
}