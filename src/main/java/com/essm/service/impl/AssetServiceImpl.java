package com.essm.service.impl;

import com.essm.entity.Asset;
import com.essm.mapper.AssetMapper;
import com.essm.service.AssetService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class AssetServiceImpl implements AssetService {

    @Autowired
    private AssetMapper assetMapper;

    @Override
    public List<Asset> findAll() {
        return assetMapper.findAll();
    }

    @Override
    public List<Asset> findByCondition(Map<String, Object> condition) {
        return assetMapper.findByCondition(condition);
    }

    @Override
    public Asset findById(Integer id) {
        return assetMapper.findById(id);
    }

    @Override
    public boolean save(Asset asset) {
        return assetMapper.insert(asset) > 0;
    }

    @Override
    public boolean update(Asset asset) {
        return assetMapper.update(asset) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return assetMapper.delete(id) > 0;
    }
}
