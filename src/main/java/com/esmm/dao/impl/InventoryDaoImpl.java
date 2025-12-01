package com.esmm.dao.impl;

import com.esmm.dao.InventoryDao;
import com.esmm.entity.Inventory;
import org.springframework.stereotype.Repository;

/**
 * 库存信息DAO实现类
 */
@Repository
public class InventoryDaoImpl extends BaseDaoImpl<Inventory, Long> implements InventoryDao {
    
    @Override
    public Inventory findByBatchNumber(String batchNumber) {
        String hql = "from Inventory where batchNumber = ?";
        java.util.List<Inventory> list = findByHql(hql, batchNumber);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<Inventory> findByChemicalId(Long chemicalId) {
        String hql = "from Inventory where chemical.id = ? and currentQuantity > 0";
        return findByHql(hql, chemicalId);
    }
    
    @Override
    public java.util.List<Inventory> findByLowStock() {
        String hql = "from Inventory where currentQuantity <= minQuantity and minQuantity > 0";
        return findByHql(hql);
    }
    
    @Override
    public java.util.List<Inventory> findByExpiringSoon() {
        // 查询90天内过期的库存
        String hql = "from Inventory where expiryDate is not null and expiryDate <= date_add(current_date(), interval 90 day)";
        return findByHql(hql);
    }
}