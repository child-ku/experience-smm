package com.essm.service;

import com.essm.entity.AssetInfo;

import java.util.List;

public interface AssetInfoService {
    AssetInfo findById(Integer id);
    List<AssetInfo> findAll();
    List<AssetInfo> findByCondition(String assetName, Integer categoryId, String status, Integer departmentId);
    void save(AssetInfo assetInfo);
    void update(AssetInfo assetInfo);
    void delete(Integer id);
}
