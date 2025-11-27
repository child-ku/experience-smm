package com.essm.service.impl;

import com.essm.entity.AssetHistory;
import com.essm.mapper.AssetHistoryMapper;
import com.essm.service.AssetHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AssetHistoryServiceImpl implements AssetHistoryService {

    @Autowired
    private AssetHistoryMapper assetHistoryMapper;

    @Override
    public List<AssetHistory> findByAssetId(Integer assetId) {
        return assetHistoryMapper.findByAssetId(assetId);
    }

    @Override
    public void save(AssetHistory assetHistory) {
        assetHistoryMapper.insert(assetHistory);
    }
}
