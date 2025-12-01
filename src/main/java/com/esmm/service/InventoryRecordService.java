package com.esmm.service;

import com.esmm.entity.InventoryRecord;

import java.util.List;

/**
 * 库存变动记录Service接口
 */
public interface InventoryRecordService {
    
    /**
     * 保存库存变动记录
     */
    void save(InventoryRecord inventoryRecord);
    
    /**
     * 根据ID查询库存变动记录
     */
    InventoryRecord findById(Long id);
    
    /**
     * 根据库存ID查询变动记录列表
     */
    List<InventoryRecord> findByInventoryId(Long inventoryId);
    
    /**
     * 根据危化品ID查询变动记录列表
     */
    List<InventoryRecord> findByChemicalId(Long chemicalId);
    
    /**
     * 根据操作类型查询变动记录
     */
    List<InventoryRecord> findByOperationType(Integer operationType);
}