package com.essm.service.impl;

import com.essm.entity.UseApplication;
import com.essm.mapper.UseApplicationMapper;
import com.essm.service.UseApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class UseApplicationServiceImpl implements UseApplicationService {

    @Autowired
    private UseApplicationMapper useApplicationMapper;

    @Override
    public List<UseApplication> findAll() {
        return useApplicationMapper.findAll();
    }

    @Override
    public List<UseApplication> findByCondition(Map<String, Object> condition) {
        return useApplicationMapper.findByCondition(condition);
    }

    @Override
    public UseApplication findById(Integer id) {
        return useApplicationMapper.findById(id);
    }

    @Override
    public boolean save(UseApplication application) {
        return useApplicationMapper.insert(application) > 0;
    }

    @Override
    public boolean update(UseApplication application) {
        return useApplicationMapper.update(application) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return useApplicationMapper.delete(id) > 0;
    }
}
