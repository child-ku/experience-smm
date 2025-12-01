package com.esmm.dao;

import com.esmm.entity.Chemical;

/**
 * 危化品DAO接口
 */
public interface ChemicalDao extends BaseDao<Chemical, Long> {
    
    /**
     * 根据CAS号查询危化品
     */
    Chemical findByCas(String cas);
    
    /**
     * 根据名称模糊查询危化品
     */
    java.util.List<Chemical> findByNameLike(String name);
    
    /**
     * 根据危险性分类查询危化品
     */
    java.util.List<Chemical> findByHazardType(String hazardType);
    
    /**
     * 查询需要特殊存储条件的危化品
     */
    java.util.List<Chemical> findWithSpecialStorageRequirements();
}