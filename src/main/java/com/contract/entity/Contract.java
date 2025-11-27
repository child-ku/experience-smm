package com.contract.entity;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

public class Contract {
    private Integer id;
    private String contractNo;
    private String contractName;
    private String contractType;
    private String signingObject;
    private BigDecimal contractAmount;
    private Date signingDate;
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

    // getter and setter methods
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getContractNo() { return contractNo; }
    public void setContractNo(String contractNo) { this.contractNo = contractNo; }
    public String getContractName() { return contractName; }
    public void setContractName(String contractName) { this.contractName = contractName; }
    public String getContractType() { return contractType; }
    public void setContractType(String contractType) { this.contractType = contractType; }
    public String getSigningObject() { return signingObject; }
    public void setSigningObject(String signingObject) { this.signingObject = signingObject; }
    public BigDecimal getContractAmount() { return contractAmount; }
    public void setContractAmount(BigDecimal contractAmount) { this.contractAmount = contractAmount; }
    public Date getSigningDate() { return signingDate; }
    public void setSigningDate(Date signingDate) { this.signingDate = signingDate; }
    public Date getEffectiveDate() { return effectiveDate; }
    public void setEffectiveDate(Date effectiveDate) { this.effectiveDate = effectiveDate; }
    public Date getExpireDate() { return expireDate; }
    public void setExpireDate(Date expireDate) { this.expireDate = expireDate; }
    public String getMainClauses() { return mainClauses; }
    public void setMainClauses(String mainClauses) { this.mainClauses = mainClauses; }
    public String getDeliveryContent() { return deliveryContent; }
    public void setDeliveryContent(String deliveryContent) { this.deliveryContent = deliveryContent; }
    public String getServiceStandard() { return serviceStandard; }
    public void setServiceStandard(String serviceStandard) { this.serviceStandard = serviceStandard; }
    public String getLiability() { return liability; }
    public void setLiability(String liability) { this.liability = liability; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Integer getCreatorId() { return creatorId; }
    public void setCreatorId(Integer creatorId) { this.creatorId = creatorId; }
    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }
    public Date getUpdateTime() { return updateTime; }
    public void setUpdateTime(Date updateTime) { this.updateTime = updateTime; }
    public User getCreator() { return creator; }
    public void setCreator(User creator) { this.creator = creator; }
    public List<ContractAttachment> getAttachments() { return attachments; }
    public void setAttachments(List<ContractAttachment> attachments) { this.attachments = attachments; }
    public List<ContractApproval> getApprovals() { return approvals; }
    public void setApprovals(List<ContractApproval> approvals) { this.approvals = approvals; }
}