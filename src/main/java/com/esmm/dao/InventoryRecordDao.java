package com.esmm.dao;

import com.esmm.entity.InventoryRecord;

/**
 * 库存变动记录DAO接口
 */
public interface InventoryRecordDao extends BaseDao<InventoryRecord, Long> {
    
    /**
     * 根据库存ID查询变动记录列表
     */
    java.util.List<InventoryRecord> findByInventoryId(Long inventoryId);
    
    /**
     * 根据危化品ID查询变动记录列表
     */
    java.util.List<InventoryRecord> findByChemicalId(Long chemicalId);
    
    /**
     * 根据操作类型查询变动记录
     */
    java.util.List<InventoryRecord> findByOperationType(Integer operationType);
}