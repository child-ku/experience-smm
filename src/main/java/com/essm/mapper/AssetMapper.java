package com.essm.mapper;

import com.essm.entity.Asset;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface AssetMapper {
    List<Asset> findAll();
    List<Asset> findByCondition(Map<String, Object> condition);
    Asset findById(Integer id);
    int insert(Asset asset);
    int update(Asset asset);
    int delete(Integer id);
}
