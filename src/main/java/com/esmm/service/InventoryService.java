package com.esmm.service;

import com.esmm.entity.Inventory;

import java.util.List;

/**
 * 库存信息Service接口
 */
public interface InventoryService {
    
    /**
     * 保存库存信息
     */
    void save(Inventory inventory);
    
    /**
     * 更新库存信息
     */
    void update(Inventory inventory);
    
    /**
     * 删除库存信息
     */
    void delete(Long id);
    
    /**
     * 根据ID查询库存信息
     */
    Inventory findById(Long id);
    
    /**
     * 根据批次号查询库存
     */
    Inventory findByBatchNumber(String batchNumber);
    
    /**
     * 根据危化品ID查询库存列表
     */
    List<Inventory> findByChemicalId(Long chemicalId);
    
    /**
     * 查询库存预警的危化品
     */
    List<Inventory> findByLowStock();
    
    /**
     * 查询即将过期的库存
     */
    List<Inventory> findByExpiringSoon();
    
    /**
     * 更新库存数量
     */
    void updateInventoryQuantity(Long id, Integer quantity);
}