package com.essm.mapper;

import com.essm.entity.UseApplication;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface UseApplicationMapper {
    List<UseApplication> findAll();
    List<UseApplication> findByCondition(Map<String, Object> condition);
    UseApplication findById(Integer id);
    int insert(UseApplication application);
    int update(UseApplication application);
    int delete(Integer id);
}
