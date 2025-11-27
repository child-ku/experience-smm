package com.essm.mapper;

import com.essm.entity.AssetCategory;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AssetCategoryMapper {
    AssetCategory findById(Integer id);
    List<AssetCategory> findAll();
    void insert(AssetCategory category);
    void update(AssetCategory category);
    void delete(Integer id);
}
