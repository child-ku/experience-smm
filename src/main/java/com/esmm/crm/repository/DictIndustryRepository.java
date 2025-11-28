package com.esmm.crm.repository;

import com.esmm.crm.entity.DictIndustry;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface DictIndustryRepository extends JpaRepository<DictIndustry, Long> {
    List<DictIndustry> findByStatusOrderBySortOrderAsc(Integer status);
}
