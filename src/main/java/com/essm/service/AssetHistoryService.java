package com.essm.service;

import com.essm.entity.AssetHistory;

import java.util.List;

public interface AssetHistoryService {
    List<AssetHistory> findByAssetId(Integer assetId);
    void save(AssetHistory assetHistory);
}
