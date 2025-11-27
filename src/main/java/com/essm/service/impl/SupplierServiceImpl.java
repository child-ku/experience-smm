package com.essm.service.impl;

import com.essm.entity.Supplier;
import com.essm.mapper.SupplierMapper;
import com.essm.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SupplierServiceImpl implements SupplierService {

    @Autowired
    private SupplierMapper supplierMapper;

    @Override
    public List<Supplier> findAll() {
        return supplierMapper.findAll();
    }

    @Override
    public Supplier findById(Integer id) {
        return supplierMapper.findById(id);
    }

    @Override
    public boolean save(Supplier supplier) {
        return supplierMapper.insert(supplier) > 0;
    }

    @Override
    public boolean update(Supplier supplier) {
        return supplierMapper.update(supplier) > 0;
    }

    @Override
    public boolean delete(Integer id) {
        return supplierMapper.delete(id) > 0;
    }
}
