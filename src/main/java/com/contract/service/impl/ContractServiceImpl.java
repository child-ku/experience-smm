package com.contract.service.impl;

import com.contract.mapper.ContractMapper;
import com.contract.mapper.ContractApprovalMapper;
import com.contract.model.Contract;
import com.contract.model.ContractApproval;
import com.contract.service.ContractService;
import com.contract.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("contractService")
@Transactional
public class ContractServiceImpl implements ContractService {

    @Autowired
    private ContractMapper contractMapper;

    @Autowired
    private ContractApprovalMapper contractApprovalMapper;

    @Autowired
    private UserService userService;

    @Override
    public List<Contract> findAllContracts() {
        return contractMapper.findAll();
    }

    @Override
    public List<Contract> findContractsByCreatorId(Integer creatorId) {
        return contractMapper.findByCreatorId(creatorId);
    }

    @Override
    public List<Contract> findContractsByDepartment(String department) {
        return contractMapper.findByDepartment(department);
    }

    @Override
    public Contract findContractById(Integer id) {
        return contractMapper.findById(id);
    }

    @Override
    public void saveContract(Contract contract) {
        contractMapper.insert(contract);
    }

    @Override
    public void updateContract(Contract contract) {
        contractMapper.update(contract);
    }

    @Override
    public void deleteContract(Integer id) {
        contractMapper.delete(id);
    }

    @Override
    public List<Contract> findContractsByStatus(String status) {
        return contractMapper.findByStatus(status);
    }

    @Override
    public void submitForApproval(Integer contractId) {
        Contract contract = contractMapper.findById(contractId);
        contract.setStatus("审批中");
        contractMapper.update(contract);

        // 自动创建第一级审批（部门经理）
        ContractApproval approval = new ContractApproval();
        approval.setContractId(contractId);
        approval.setApprovalLevel(1);
        // 这里简化处理，实际应根据合同金额和部门获取相应的审批人
        approval.setApproverId(2); // 部门经理ID
        contractApprovalMapper.insert(approval);
    }

    @Override
    public void approveContract(Integer contractId, Integer approverId, String opinion, String result) {
        Contract contract = contractMapper.findById(contractId);
        List<ContractApproval> approvals = contractApprovalMapper.findByContractId(contractId);

        // 找到当前审批记录
        ContractApproval currentApproval = null;
        for (ContractApproval approval : approvals) {
            if (approval.getApproverId().equals(approverId) && approval.getApprovalResult() == null) {
                currentApproval = approval;
                break;
            }
        }

        if (currentApproval != null) {
            currentApproval.setApprovalOpinion(opinion);
            currentApproval.setApprovalResult(result);
            contractApprovalMapper.update(currentApproval);

            if ("通过".equals(result)) {
                // 根据合同金额判断是否需要进一步审批
                double amount = contract.getAmount().doubleValue();
                if (amount < 100000) {
                    // 部门经理审批通过即可生效
                    contract.setStatus("已生效");
                } else if (amount < 500000) {
                    // 需要法务和财务审批
                    if (currentApproval.getApprovalLevel() == 1) {
                        // 创建法务审批
                        ContractApproval legalApproval = new ContractApproval();
                        legalApproval.setContractId(contractId);
                        legalApproval.setApprovalLevel(2);
                        legalApproval.setApproverId(4); // 法务人员ID
                        contractApprovalMapper.insert(legalApproval);
                    } else if (currentApproval.getApprovalLevel() == 2) {
                        // 创建财务审批
                        ContractApproval financeApproval = new ContractApproval();
                        financeApproval.setContractId(contractId);
                        financeApproval.setApprovalLevel(3);
                        financeApproval.setApproverId(5); // 财务人员ID
                        contractApprovalMapper.insert(financeApproval);
                    } else if (currentApproval.getApprovalLevel() == 3) {
                        contract.setStatus("已生效");
                    }
                } else {
                    // 需要总经理最终审批
                    if (currentApproval.getApprovalLevel() == 3) {
                        ContractApproval gmApproval = new ContractApproval();
                        gmApproval.setContractId(contractId);
                        gmApproval.setApprovalLevel(4);
                        gmApproval.setApproverId(1); // 总经理ID（管理员）
                        contractApprovalMapper.insert(gmApproval);
                    } else if (currentApproval.getApprovalLevel() == 4) {
                        contract.setStatus("已生效");
                    }
                }
            } else {
                // 审批不通过，合同状态改为草稿
                contract.setStatus("草稿");
            }
            contractMapper.update(contract);
        }
    }
}