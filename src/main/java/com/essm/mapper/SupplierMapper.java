package com.essm.mapper;

import com.essm.entity.Supplier;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface SupplierMapper {
    List<Supplier> findAll();
    Supplier findById(Integer id);
    int insert(Supplier supplier);
    int update(Supplier supplier);
    int delete(Integer id);
}