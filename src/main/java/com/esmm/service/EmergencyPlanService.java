package com.esmm.service;

import com.esmm.entity.EmergencyPlan;

import java.util.List;

/**
 * 应急处理预案Service接口
 */
public interface EmergencyPlanService {
    
    /**
     * 保存应急处理预案
     */
    void save(EmergencyPlan emergencyPlan);
    
    /**
     * 更新应急处理预案
     */
    void update(EmergencyPlan emergencyPlan);
    
    /**
     * 删除应急处理预案
     */
    void delete(Long id);
    
    /**
     * 根据ID查询应急处理预案
     */
    EmergencyPlan findById(Long id);
    
    /**
     * 根据危化品ID查询应急处理预案列表
     */
    List<EmergencyPlan> findByChemicalId(Long chemicalId);
    
    /**
     * 根据应急类型查询应急处理预案
     */
    List<EmergencyPlan> findByEmergencyType(String emergencyType);
    
    /**
     * 查询指定危化品的最新版本应急处理预案
     */
    EmergencyPlan findLatestByChemicalId(Long chemicalId);
}