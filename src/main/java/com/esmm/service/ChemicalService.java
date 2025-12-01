package com.esmm.service;

import com.esmm.entity.Chemical;

import java.util.List;

/**
 * 危化品Service接口
 */
public interface ChemicalService {
    
    /**
     * 根据CAS号查询危化品
     */
    Chemical findByCas(String cas);
    
    /**
     * 保存危化品
     */
    void save(Chemical chemical);
    
    /**
     * 更新危化品
     */
    void update(Chemical chemical);
    
    /**
     * 删除危化品
     */
    void delete(Long id);
    
    /**
     * 根据ID查询危化品
     */
    Chemical findById(Long id);
    
    /**
     * 根据名称模糊查询危化品
     */
    List<Chemical> findByNameLike(String name);
    
    /**
     * 根据危险性分类查询危化品
     */
    List<Chemical> findByHazardType(String hazardType);
    
    /**
     * 查询需要特殊存储条件的危化品
     */
    List<Chemical> findWithSpecialStorageRequirements();
}