package com.esmm.repository;

import com.esmm.entity.CollectionPlan;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CollectionPlanRepository extends JpaRepository<CollectionPlan, Long> {
}
