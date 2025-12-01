package com.esmm.service.impl;

import com.esmm.dao.MsdsFileDao;
import com.esmm.entity.MsdsFile;
import com.esmm.service.MsdsFileService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * MSDS文件Service实现类
 */
@Service
@Transactional
public class MsdsFileServiceImpl implements MsdsFileService {
    
    @Autowired
    private MsdsFileDao msdsFileDao;
    
    @Override
    public void save(MsdsFile msdsFile) {
        msdsFileDao.save(msdsFile);
    }
    
    @Override
    public void update(MsdsFile msdsFile) {
        msdsFileDao.update(msdsFile);
    }
    
    @Override
    public void delete(Long id) {
        msdsFileDao.delete(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public MsdsFile findById(Long id) {
        return msdsFileDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<MsdsFile> findByChemicalId(Long chemicalId) {
        return msdsFileDao.findByChemicalId(chemicalId);
    }
    
    @Override
    @Transactional(readOnly = true)
    public MsdsFile findLatestByChemicalId(Long chemicalId) {
        return msdsFileDao.findLatestByChemicalId(chemicalId);
    }
}