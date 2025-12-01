package com.esmm.dao;

import com.esmm.entity.Supplier;

/**
 * 供应商DAO接口
 */
public interface SupplierDao extends BaseDao<Supplier, Long> {
    
    /**
     * 根据供应商名称查询供应商
     */
    Supplier findByName(String name);
    
    /**
     * 查询所有启用的供应商
     */
    java.util.List<Supplier> findAllEnabled();
    
    /**
     * 根据联系人电话查询供应商
     */
    Supplier findByContactPhone(String contactPhone);
}