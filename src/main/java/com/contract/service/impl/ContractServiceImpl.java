package com.contract.service.impl;

import com.contract.entity.Contract;
import com.contract.mapper.ContractMapper;
import com.contract.service.ContractService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ContractServiceImpl implements ContractService {

    @Autowired
    private ContractMapper contractMapper;

    @Override
    public List<Contract> findAll() {
        return contractMapper.findAll();
    }

    @Override
    public List<Contract> findByCreatorId(Integer creatorId) {
        return contractMapper.findByCreatorId(creatorId);
    }

    @Override
    public List<Contract> findByDepartment(String department) {
        return contractMapper.findByDepartment(department);
    }

    @Override
    public Contract findById(Integer id) {
        return contractMapper.findById(id);
    }

    @Override
    public void save(Contract contract) {
        contractMapper.insert(contract);
    }

    @Override
    public void update(Contract contract) {
        contractMapper.update(contract);
    }

    @Override
    public void delete(Integer id) {
        contractMapper.delete(id);
    }
}
