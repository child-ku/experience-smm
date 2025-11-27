package com.contract.entity;

import java.util.Date;

public class ContractApproval {
    private Integer id;
    private Integer contractId;
    private Integer approverId;
    private String approvalOpinion;
    private String approvalResult;
    private Date approvalTime;
    private Integer approvalOrder;
    private User approver;

    // getter and setter methods
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public Integer getContractId() { return contractId; }
    public void setContractId(Integer contractId) { this.contractId = contractId; }
    public Integer getApproverId() { return approverId; }
    public void setApproverId(Integer approverId) { this.approverId = approverId; }
    public String getApprovalOpinion() { return approvalOpinion; }
    public void setApprovalOpinion(String approvalOpinion) { this.approvalOpinion = approvalOpinion; }
    public String getApprovalResult() { return approvalResult; }
    public void setApprovalResult(String approvalResult) { this.approvalResult = approvalResult; }
    public Date getApprovalTime() { return approvalTime; }
    public void setApprovalTime(Date approvalTime) { this.approvalTime = approvalTime; }
    public Integer getApprovalOrder() { return approvalOrder; }
    public void setApprovalOrder(Integer approvalOrder) { this.approvalOrder = approvalOrder; }
    public User getApprover() { return approver; }
    public void setApprover(User approver) { this.approver = approver; }
}