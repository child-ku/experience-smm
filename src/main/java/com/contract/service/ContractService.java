package com.contract.service;

import com.contract.model.Contract;

import java.util.List;

public interface ContractService {
    List<Contract> findAllContracts();
    List<Contract> findContractsByCreatorId(Integer creatorId);
    List<Contract> findContractsByDepartment(String department);
    Contract findContractById(Integer id);
    void saveContract(Contract contract);
    void updateContract(Contract contract);
    void deleteContract(Integer id);
    List<Contract> findContractsByStatus(String status);
    void submitForApproval(Integer contractId);
    void approveContract(Integer contractId, Integer approverId, String opinion, String result);
}
