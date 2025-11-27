package com.contract.service;

import com.contract.entity.Contract;

import java.util.List;

public interface ContractService {
    List<Contract> findAll();
    List<Contract> findByCreatorId(Integer creatorId);
    List<Contract> findByDepartment(String department);
    Contract findById(Integer id);
    void save(Contract contract);
    void update(Contract contract);
    void delete(Integer id);
}
