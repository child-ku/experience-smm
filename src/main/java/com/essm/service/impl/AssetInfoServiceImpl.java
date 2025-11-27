package com.essm.service.impl;

import com.essm.entity.AssetInfo;
import com.essm.mapper.AssetInfoMapper;
import com.essm.service.AssetInfoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AssetInfoServiceImpl implements AssetInfoService {

    @Autowired
    private AssetInfoMapper assetInfoMapper;

    @Override
    public AssetInfo findById(Integer id) {
        return assetInfoMapper.findById(id);
    }

    @Override
    public List<AssetInfo> findAll() {
        return assetInfoMapper.findAll();
    }

    @Override
    public List<AssetInfo> findByCondition(String assetName, Integer categoryId, String status, Integer departmentId) {
        return assetInfoMapper.findByCondition(assetName, categoryId, status, departmentId);
    }

    @Override
    public void save(AssetInfo assetInfo) {
        assetInfoMapper.insert(assetInfo);
    }

    @Override
    public void update(AssetInfo assetInfo) {
        assetInfoMapper.update(assetInfo);
    }

    @Override
    public void delete(Integer id) {
        assetInfoMapper.delete(id);
    }
}
