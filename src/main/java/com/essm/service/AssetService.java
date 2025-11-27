package com.essm.service;

import com.essm.entity.Asset;

import java.util.List;
import java.util.Map;

public interface AssetService {
    List<Asset> findAll();
    List<Asset> findByCondition(Map<String, Object> condition);
    Asset findById(Integer id);
    boolean save(Asset asset);
    boolean update(Asset asset);
    boolean delete(Integer id);
}
