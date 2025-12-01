package com.esmm.dao.impl;

import com.esmm.dao.SupplierDao;
import com.esmm.entity.Supplier;
import org.springframework.stereotype.Repository;

/**
 * 供应商DAO实现类
 */
@Repository
public class SupplierDaoImpl extends BaseDaoImpl<Supplier, Long> implements SupplierDao {
    
    @Override
    public Supplier findByName(String name) {
        String hql = "from Supplier where name = ? and status = 1";
        java.util.List<Supplier> list = findByHql(hql, name);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<Supplier> findAllEnabled() {
        String hql = "from Supplier where status = 1 order by name asc";
        return findByHql(hql);
    }
    
    @Override
    public Supplier findByContactPhone(String contactPhone) {
        String hql = "from Supplier where contactPhone = ? and status = 1";
        java.util.List<Supplier> list = findByHql(hql, contactPhone);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
}