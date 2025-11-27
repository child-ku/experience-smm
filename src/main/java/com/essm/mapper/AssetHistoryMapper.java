package com.essm.mapper;

import com.essm.entity.AssetHistory;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AssetHistoryMapper {
    List<AssetHistory> findByAssetId(Integer assetId);
    void insert(AssetHistory assetHistory);
}
