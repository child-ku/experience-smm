package com.essm.mapper;

import com.essm.entity.AssetInfo;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface AssetInfoMapper {
    AssetInfo findById(Integer id);
    List<AssetInfo> findAll();
    List<AssetInfo> findByCondition(@Param("assetName") String assetName,
                                   @Param("categoryId") Integer categoryId,
                                   @Param("status") String status,
                                   @Param("departmentId") Integer departmentId);
    void insert(AssetInfo assetInfo);
    void update(AssetInfo assetInfo);
    void delete(Integer id);
}
