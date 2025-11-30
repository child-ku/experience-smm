package com.esmm.service;

import com.esmm.entity.TrainingDemand;

import java.util.List;

public interface TrainingDemandService {

    TrainingDemand save(TrainingDemand demand);

    TrainingDemand findById(Long id);

    List<TrainingDemand> findAll();

    List<TrainingDemand> findByProposerId(Long proposerId);

    List<TrainingDemand> findByStatus(String status);

    List<TrainingDemand> findByDemandType(String demandType);

    void deleteById(Long id);
}
