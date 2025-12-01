package com.hazard.repository;

import com.hazard.entity.Inventory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface InventoryRepository extends JpaRepository<Inventory, Long> {

    List<Inventory> findByChemicalId(Long chemicalId);

    Inventory findByBatchNumber(String batchNumber);

}
