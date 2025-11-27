package com.contract.mapper;

import com.contract.model.Contract;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ContractMapper {
    List<Contract> findAll();
    List<Contract> findByCreatorId(@Param("creatorId") Integer creatorId);
    List<Contract> findByDepartment(@Param("department") String department);
    Contract findById(@Param("id") Integer id);
    void insert(Contract contract);
    void update(Contract contract);
    void delete(@Param("id") Integer id);
    List<Contract> findByStatus(@Param("status") String status);
}