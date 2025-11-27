package com.essm.mapper;

import com.essm.entity.AssetHistory;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface AssetHistoryMapper {
    List<AssetHistory> findByAssetId(@Param("assetId") Integer assetId);
    int insert(AssetHistory history);
}
