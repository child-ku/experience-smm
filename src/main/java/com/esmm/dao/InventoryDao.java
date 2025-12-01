package com.esmm.dao;

import com.esmm.entity.Inventory;

/**
 * 库存信息DAO接口
 */
public interface InventoryDao extends BaseDao<Inventory, Long> {
    
    /**
     * 根据批次号查询库存
     */
    Inventory findByBatchNumber(String batchNumber);
    
    /**
     * 根据危化品ID查询库存列表
     */
    java.util.List<Inventory> findByChemicalId(Long chemicalId);
    
    /**
     * 查询库存预警的危化品
     */
    java.util.List<Inventory> findByLowStock();
    
    /**
     * 查询即将过期的库存
     */
    java.util.List<Inventory> findByExpiringSoon();
}