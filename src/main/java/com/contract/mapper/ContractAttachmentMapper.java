package com.contract.mapper;

import com.contract.entity.ContractAttachment;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ContractAttachmentMapper {
    List<ContractAttachment> findByContractId(@Param("contractId") Integer contractId);
    ContractAttachment findById(@Param("id") Integer id);
    void insert(ContractAttachment attachment);
    void delete(@Param("id") Integer id);
}