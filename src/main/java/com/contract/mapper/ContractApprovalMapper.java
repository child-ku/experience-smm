package com.contract.mapper;

import com.contract.entity.ContractApproval;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ContractApprovalMapper {
    List<ContractApproval> findByContractId(@Param("contractId") Integer contractId);
    ContractApproval findById(@Param("id") Integer id);
    void insert(ContractApproval approval);
    void update(ContractApproval approval);
}