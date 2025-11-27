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
    private AssetCategoryMapper assetCategoryMapper;

    @Override
    public AssetCategory findById(Integer id) {
        return assetCategoryMapper.findById(id);
    }

    @Override
    public List<AssetCategory> findAll() {
        return assetCategoryMapper.findAll();
    }

    @Override
    public void save(AssetCategory category) {
        assetCategoryMapper.insert(category);
    }

    @Override
    public void update(AssetCategory category) {
        assetCategoryMapper.update(category);
    }

    @Override
    public void delete(Integer id) {
        assetCategoryMapper.delete(id);
    }
}
