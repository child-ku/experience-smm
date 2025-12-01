package com.esmm.dao.impl;

import com.esmm.dao.ChemicalDao;
import com.esmm.entity.Chemical;
import org.springframework.stereotype.Repository;

/**
 * 危化品DAO实现类
 */
@Repository
public class ChemicalDaoImpl extends BaseDaoImpl<Chemical, Long> implements ChemicalDao {
    
    @Override
    public Chemical findByCas(String cas) {
        String hql = "from Chemical where cas = ? and status = 1";
        java.util.List<Chemical> list = findByHql(hql, cas);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<Chemical> findByNameLike(String name) {
        String hql = "from Chemical where (chineseName like ? or englishName like ?) and status = 1";
        return findByHql(hql, "%" + name + "%", "%" + name + "%");
    }
    
    @Override
    public java.util.List<Chemical> findByHazardType(String hazardType) {
        String hql = "from Chemical where hazardType like ? and status = 1";
        return findByHql(hql, "%" + hazardType + "%");
    }
    
    @Override
    public java.util.List<Chemical> findWithSpecialStorageRequirements() {
        String hql = "from Chemical where (storageTemperature != null or specialStorageRequirements is not empty) and status = 1";
        return findByHql(hql);
    }
}