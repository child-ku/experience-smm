package com.esmm.service.impl;

import com.esmm.dao.ChemicalDao;
import com.esmm.entity.Chemical;
import com.esmm.service.ChemicalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 危化品Service实现类
 */
@Service
@Transactional
public class ChemicalServiceImpl implements ChemicalService {
    
    @Autowired
    private ChemicalDao chemicalDao;
    
    @Override
    @Transactional(readOnly = true)
    public Chemical findByCas(String cas) {
        return chemicalDao.findByCas(cas);
    }
    
    @Override
    public void save(Chemical chemical) {
        chemicalDao.save(chemical);
    }
    
    @Override
    public void update(Chemical chemical) {
        chemicalDao.update(chemical);
    }
    
    @Override
    public void delete(Long id) {
        Chemical chemical = chemicalDao.findById(id);
        if (chemical != null) {
            chemical.setStatus(0); // 软删除
            chemicalDao.update(chemical);
        }
    }
    
    @Override
    @Transactional(readOnly = true)
    public Chemical findById(Long id) {
        return chemicalDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Chemical> findByNameLike(String name) {
        return chemicalDao.findByNameLike(name);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Chemical> findByHazardType(String hazardType) {
        return chemicalDao.findByHazardType(hazardType);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<Chemical> findWithSpecialStorageRequirements() {
        return chemicalDao.findWithSpecialStorageRequirements();
    }
}