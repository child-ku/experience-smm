package com.esmm.service;

import com.esmm.entity.Supplier;

import java.util.List;

/**
 * 供应商Service接口
 */
public interface SupplierService {
    
    /**
     * 根据供应商名称查询供应商
     */
    Supplier findByName(String name);
    
    /**
     * 保存供应商
     */
    void save(Supplier supplier);
    
    /**
     * 更新供应商
     */
    void update(Supplier supplier);
    
    /**
     * 删除供应商
     */
    void delete(Long id);
    
    /**
     * 根据ID查询供应商
     */
    Supplier findById(Long id);
    
    /**
     * 查询所有启用的供应商
     */
    List<Supplier> findAllEnabled();
}