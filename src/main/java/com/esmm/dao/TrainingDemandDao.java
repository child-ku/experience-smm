package com.esmm.dao;

import com.esmm.entity.TrainingDemand;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TrainingDemandDao extends JpaRepository<TrainingDemand, Long> {

    List<TrainingDemand> findByProposerId(Long proposerId);

    List<TrainingDemand> findByStatus(String status);

    List<TrainingDemand> findByDemandType(String demandType);
}
