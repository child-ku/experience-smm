package com.esmm.service.impl;

import com.esmm.dao.EmergencyPlanDao;
import com.esmm.entity.EmergencyPlan;
import com.esmm.service.EmergencyPlanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 应急处理预案Service实现类
 */
@Service
@Transactional
public class EmergencyPlanServiceImpl implements EmergencyPlanService {
    
    @Autowired
    private EmergencyPlanDao emergencyPlanDao;
    
    @Override
    public void save(EmergencyPlan emergencyPlan) {
        emergencyPlanDao.save(emergencyPlan);
    }
    
    @Override
    public void update(EmergencyPlan emergencyPlan) {
        emergencyPlanDao.update(emergencyPlan);
    }
    
    @Override
    public void delete(Long id) {
        emergencyPlanDao.delete(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public EmergencyPlan findById(Long id) {
        return emergencyPlanDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<EmergencyPlan> findByChemicalId(Long chemicalId) {
        return emergencyPlanDao.findByChemicalId(chemicalId);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<EmergencyPlan> findByEmergencyType(String emergencyType) {
        return emergencyPlanDao.findByEmergencyType(emergencyType);
    }
    
    @Override
    @Transactional(readOnly = true)
    public EmergencyPlan findLatestByChemicalId(Long chemicalId) {
        return emergencyPlanDao.findLatestByChemicalId(chemicalId);
    }
}