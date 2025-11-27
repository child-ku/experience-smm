package com.essm.service;

import com.essm.entity.UseApplication;

import java.util.List;
import java.util.Map;

public interface UseApplicationService {
    List<UseApplication> findAll();
    List<UseApplication> findByCondition(Map<String, Object> condition);
    UseApplication findById(Integer id);
    boolean save(UseApplication application);
    boolean update(UseApplication application);
    boolean delete(Integer id);
}
