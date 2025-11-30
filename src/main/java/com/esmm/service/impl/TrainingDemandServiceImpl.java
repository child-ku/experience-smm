package com.esmm.service.impl;

import com.esmm.dao.TrainingDemandDao;
import com.esmm.entity.TrainingDemand;
import com.esmm.service.TrainingDemandService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class TrainingDemandServiceImpl implements TrainingDemandService {

    @Autowired
    private TrainingDemandDao trainingDemandDao;

    @Override
    public TrainingDemand save(TrainingDemand demand) {
        return trainingDemandDao.save(demand);
    }

    @Override
    public TrainingDemand findById(Long id) {
        return trainingDemandDao.findById(id).orElse(null);
    }

    @Override
    public List<TrainingDemand> findAll() {
        return trainingDemandDao.findAll();
    }

    @Override
    public List<TrainingDemand> findByProposerId(Long proposerId) {
        return trainingDemandDao.findByProposerId(proposerId);
    }

    @Override
    public List<TrainingDemand> findByStatus(String status) {
        return trainingDemandDao.findByStatus(status);
    }

    @Override
    public List<TrainingDemand> findByDemandType(String demandType) {
        return trainingDemandDao.findByDemandType(demandType);
    }

    @Override
    public void deleteById(Long id) {
        trainingDemandDao.deleteById(id);
    }
}
