package com.esmm.crm.repository;

import com.esmm.crm.entity.DictCustomerType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface DictCustomerTypeRepository extends JpaRepository<DictCustomerType, Long> {
    List<DictCustomerType> findByStatusOrderBySortOrderAsc(Integer status);
}
