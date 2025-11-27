package com.contract.model;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

public class Contract {
    private Integer id;
    private String contractNo;
    private String contractName;
    private String contractType;
    private String counterparty;
    private BigDecimal amount;
    private Date signDate;
    private Date effectiveDate;
    private Date expireDate;
    private String mainClauses;
    private String deliveryContent;
    private String serviceStandard;
    private String liability;
    private String status;
    private Integer creatorId;
    private Date createTime;
    private Date updateTime;
    private User creator;
    private List<ContractAttachment> attachments;
    private List<ContractApproval> approvals;

    // Getters and Setters
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getContractNo() {
        return contractNo;
    }

    public void setContractNo(String contractNo) {
        this.contractNo = contractNo;
    }

    public String getContractName() {
        return contractName;
    }

    public void setContractName(String contractName) {
        this.contractName = contractName;
    }

    public String getContractType() {
        return contractType;
    }

    public void setContractType(String contractType) {
        this.contractType = contractType;
    }

    public String getCounterparty() {
        return counterparty;
    }

    public void setCounterparty(String counterparty) {
        this.counterparty = counterparty;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public Date getSignDate() {
        return signDate;
    }

    public void setSignDate(Date signDate) {
        this.signDate = signDate;
    }

    public Date getEffectiveDate() {
        return effectiveDate;
    }

    public void setEffectiveDate(Date effectiveDate) {
        this.effectiveDate = effectiveDate;
    }

    public Date getExpireDate() {
        return expireDate;
    }

    public void setExpireDate(Date expireDate) {
        this.expireDate = expireDate;
    }

    public String getMainClauses() {
        return mainClauses;
    }

    public void setMainClauses(String mainClauses) {
        this.mainClauses = mainClauses;
    }

    public String getDeliveryContent() {
        return deliveryContent;
    }

    public void setDeliveryContent(String deliveryContent) {
        this.deliveryContent = deliveryContent;
    }

    public String getServiceStandard() {
        return serviceStandard;
    }

    public void setServiceStandard(String serviceStandard) {
        this.serviceStandard = serviceStandard;
    }

    public String getLiability() {
        return liability;
    }

    public void setLiability(String liability) {
        this.liability = liability;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Integer getCreatorId() {
        return creatorId;
    }

    public void setCreatorId(Integer creatorId) {
        this.creatorId = creatorId;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public User getCreator() {
        return creator;
    }

    public void setCreator(User creator) {
        this.creator = creator;
    }

    public List<ContractAttachment> getAttachments() {
        return attachments;
    }

    public void setAttachments(List<ContractAttachment> attachments) {
        this.attachments = attachments;
    }

    public List<ContractApproval> getApprovals() {
        return approvals;
    }

    public void setApprovals(List<ContractApproval> approvals) {
        this.approvals = approvals;
    }
}