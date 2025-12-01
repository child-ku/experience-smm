package com.esmm.service.impl;

import com.esmm.dao.SupplierDao;
import com.esmm.entity.Supplier;
import com.esmm.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 供应商Service实现类
 */
@Service
@Transactional
public class SupplierServiceImpl implements SupplierService {
    
    @Autowired
    private SupplierDao supplierDao;
    
    @Override
    @Transactional(readOnly = true)
    public Supplier findByName(String name) {
        return supplierDao.findByName(name);
    }
    
    @Override
    public void save(Supplier supplier) {
        supplierDao.save(supplier);
    }
    
    @Override
    public void update(Supplier supplier) {
        supplierDao.update(supplier);
    }
    
    @Override
    public void delete(Long id) {
        Supplier supplier = supplierDao.findById(id);
        if (supplier != null) {
            supplier.setStatus(0); // 软删除
            supplierDao.update(supplier);
        }
    }
    
    @Override
    @Transactional(readOnly = true)
    public Supplier findById(Long id) {
        return supplierDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Supplier> findAllEnabled() {
        return supplierDao.findAllEnabled();
    }
}