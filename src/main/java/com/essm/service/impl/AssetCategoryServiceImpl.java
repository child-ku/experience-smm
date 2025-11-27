package com.essm.service.impl;

import com.essm.entity.AssetCategory;
import com.essm.mapper.AssetCategoryMapper;
import com.essm.service.AssetCategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AssetCategoryServiceImpl implements AssetCategoryService {

    @Autowired
    private AssetCategoryMapper categoryMapper;

    @Override
    public List<AssetCategory> findAll() {
        return categoryMapper.findAll();
    }

    @Override
    public AssetCategory findById(Integer id) {
        return categoryMapper.findById(id);
    }

    @Override
    public boolean save(AssetCategory category) {
        return categoryMapper.insert(category) > 0;
    }

    @Override
    public boolean update(AssetCategory category) {
        return categoryMapper.update(category) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return categoryMapper.delete(id) > 0;
    }
}
