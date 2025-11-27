package com.essm.mapper;

import com.essm.entity.AssetCategory;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AssetCategoryMapper {
    List<AssetCategory> findAll();
    AssetCategory findById(Integer id);
    int insert(AssetCategory category);
    int update(AssetCategory category);
    int delete(Integer id);
}