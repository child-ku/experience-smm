package com.esmm.service.impl;

import com.esmm.dao.InventoryDao;
import com.esmm.entity.Inventory;
import com.esmm.service.InventoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 库存信息Service实现类
 */
@Service
@Transactional
public class InventoryServiceImpl implements InventoryService {
    
    @Autowired
    private InventoryDao inventoryDao;
    
    @Override
    public void save(Inventory inventory) {
        inventoryDao.save(inventory);
    }
    
    @Override
    public void update(Inventory inventory) {
        inventoryDao.update(inventory);
    }
    
    @Override
    public void delete(Long id) {
        inventoryDao.delete(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public Inventory findById(Long id) {
        return inventoryDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public Inventory findByBatchNumber(String batchNumber) {
        return inventoryDao.findByBatchNumber(batchNumber);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Inventory> findByChemicalId(Long chemicalId) {
        return inventoryDao.findByChemicalId(chemicalId);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Inventory> findByLowStock() {
        return inventoryDao.findByLowStock();
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Inventory> findByExpiringSoon() {
        return inventoryDao.findByExpiringSoon();
    }
    
    @Override
    public void updateInventoryQuantity(Long id, Integer quantity) {
        Inventory inventory = inventoryDao.findById(id);
        if (inventory != null) {
            inventory.setCurrentQuantity(quantity);
            inventoryDao.update(inventory);
        }
    }
}