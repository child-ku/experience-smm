package com.hazardous.chemical.repository;

import com.hazardous.chemical.entity.PurchaseApplication;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PurchaseApplicationRepository extends JpaRepository<PurchaseApplication, Long> {
}
