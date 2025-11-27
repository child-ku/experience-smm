package com.essm.service;

import com.essm.entity.AssetCategory;

import java.util.List;

public interface AssetCategoryService {
    AssetCategory findById(Integer id);
    List<AssetCategory> findAll();
    void save(AssetCategory category);
    void update(AssetCategory category);
    void delete(Integer id);
}
