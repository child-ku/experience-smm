package com.esmm.service.impl;

import com.esmm.dao.InventoryRecordDao;
import com.esmm.entity.InventoryRecord;
import com.esmm.service.InventoryRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 库存变动记录Service实现类
 */
@Service
@Transactional
public class InventoryRecordServiceImpl implements InventoryRecordService {
    
    @Autowired
    private InventoryRecordDao inventoryRecordDao;
    
    @Override
    public void save(InventoryRecord inventoryRecord) {
        inventoryRecordDao.save(inventoryRecord);
    }
    
    @Override
    @Transactional(readOnly = true)
    public InventoryRecord findById(Long id) {
        return inventoryRecordDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<InventoryRecord> findByInventoryId(Long inventoryId) {
        return inventoryRecordDao.findByInventoryId(inventoryId);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<InventoryRecord> findByChemicalId(Long chemicalId) {
        return inventoryRecordDao.findByChemicalId(chemicalId);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<InventoryRecord> findByOperationType(Integer operationType) {
        return inventoryRecordDao.findByOperationType(operationType);
    }
}