package com.esmm.dao.impl;

import com.esmm.dao.EmergencyPlanDao;
import com.esmm.entity.EmergencyPlan;
import org.springframework.stereotype.Repository;

/**
 * 应急处理预案DAO实现类
 */
@Repository
public class EmergencyPlanDaoImpl extends BaseDaoImpl<EmergencyPlan, Long> implements EmergencyPlanDao {
    
    @Override
    public java.util.List<EmergencyPlan> findByChemicalId(Long chemicalId) {
        String hql = "from EmergencyPlan where chemical.id = ? order by createTime desc";
        return findByHql(hql, chemicalId);
    }
    
    @Override
    public java.util.List<EmergencyPlan> findByEmergencyType(String emergencyType) {
        String hql = "from EmergencyPlan where emergencyType like ? order by createTime desc";
        return findByHql(hql, "%" + emergencyType + "%");
    }
    
    @Override
    public EmergencyPlan findLatestByChemicalId(Long chemicalId) {
        String hql = "from EmergencyPlan where chemical.id = ? order by createTime desc";
        java.util.List<EmergencyPlan> list = findByHql(hql, chemicalId);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
}