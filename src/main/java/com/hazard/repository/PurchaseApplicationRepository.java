package com.hazard.repository;

import com.hazard.entity.PurchaseApplication;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PurchaseApplicationRepository extends JpaRepository<PurchaseApplication, Long> {

    List<PurchaseApplication> findByApplicantId(Long applicantId);

    List<PurchaseApplication> findByStatus(Integer status);

}
