package com.essm.service;

import com.essm.entity.AssetCategory;

import java.util.List;

public interface AssetCategoryService {
    List<AssetCategory> findAll();
    AssetCategory findById(Integer id);
    boolean save(AssetCategory category);
    boolean update(AssetCategory category);
    boolean delete(Integer id);
}
