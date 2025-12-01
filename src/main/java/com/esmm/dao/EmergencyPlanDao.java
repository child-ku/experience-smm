package com.esmm.dao;

import com.esmm.entity.EmergencyPlan;

/**
 * 应急处理预案DAO接口
 */
public interface EmergencyPlanDao extends BaseDao<EmergencyPlan, Long> {
    
    /**
     * 根据危化品ID查询应急处理预案列表
     */
    java.util.List<EmergencyPlan> findByChemicalId(Long chemicalId);
    
    /**
     * 根据应急类型查询应急处理预案
     */
    java.util.List<EmergencyPlan> findByEmergencyType(String emergencyType);
    
    /**
     * 查询指定危化品的最新版本应急处理预案
     */
    EmergencyPlan findLatestByChemicalId(Long chemicalId);
}