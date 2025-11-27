package com.essm.service;

import com.essm.entity.Supplier;

import java.util.List;

public interface SupplierService {
    List<Supplier> findAll();
    Supplier findById(Integer id);
    boolean save(Supplier supplier);
    boolean update(Supplier supplier);
    boolean delete(Integer id);
}
