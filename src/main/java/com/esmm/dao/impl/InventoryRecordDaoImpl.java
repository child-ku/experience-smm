package com.esmm.dao.impl;

import com.esmm.dao.InventoryRecordDao;
import com.esmm.entity.InventoryRecord;
import org.springframework.stereotype.Repository;

/**
 * 库存变动记录DAO实现类
 */
@Repository
public class InventoryRecordDaoImpl extends BaseDaoImpl<InventoryRecord, Long> implements InventoryRecordDao {
    
    @Override
    public java.util.List<InventoryRecord> findByInventoryId(Long inventoryId) {
        String hql = "from InventoryRecord where inventory.id = ? order by operationTime desc";
        return findByHql(hql, inventoryId);
    }
    
    @Override
    public java.util.List<InventoryRecord> findByChemicalId(Long chemicalId) {
        String hql = "from InventoryRecord where chemical.id = ? order by operationTime desc";
        return findByHql(hql, chemicalId);
    }
    
    @Override
    public java.util.List<InventoryRecord> findByOperationType(Integer operationType) {
        String hql = "from InventoryRecord where operationType = ? order by operationTime desc";
        return findByHql(hql, operationType);
    }
}