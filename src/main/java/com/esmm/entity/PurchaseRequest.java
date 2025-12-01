package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;
import java.util.Set;

/**
 * 采购申请实体类
 */
@Entity
@Table(name = "purchase_request")
public class PurchaseRequest implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "request_no", nullable = false, unique = true, length = 50)
    private String requestNo; // 申请单号
    
    @Column(name = "applicant", nullable = false, length = 50)
    private String applicant; // 申请人
    
    @Column(name = "department", length = 50)
    private String department; // 所属部门
    
    @Column(name = "apply_time")
    private Date applyTime; // 申请时间
    
    @Column(name = "expected_date")
    private Date expectedDate; // 期望到货时间
    
    @Column(name = "total_amount")
    private Double totalAmount; // 申请总额
    
    @Column(name = "status", nullable = false)
    private Integer status; // 状态：0-待提交 1-待审批 2-已审批 3-已拒绝 4-已完成
    
    @Column(name = "reason", length = 500)
    private String reason; // 申请原因
    
    @Column(name = "note", length = 500)
    private String note; // 备注
    
    @Column(name = "first_approver", length = 50)
    private String firstApprover; // 一级审批人
    
    @Column(name = "first_approve_time")
    private Date firstApproveTime; // 一级审批时间
    
    @Column(name = "first_approve_opinion", length = 500)
    private String firstApproveOpinion; // 一级审批意见
    
    @Column(name = "final_approver", length = 50)
    private String finalApprover; // 最终审批人
    
    @Column(name = "final_approve_time")
    private Date finalApproveTime; // 最终审批时间
    
    @Column(name = "final_approve_opinion", length = 500)
    private String finalApproveOpinion; // 最终审批意见
    
    // 采购申请明细
    @OneToMany(mappedBy = "purchaseRequest", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<PurchaseRequestDetail> details;
    
    // getter和setter方法
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getRequestNo() {
        return requestNo;
    }
    
    public void setRequestNo(String requestNo) {
        this.requestNo = requestNo;
    }
    
    public String getApplicant() {
        return applicant;
    }
    
    public void setApplicant(String applicant) {
        this.applicant = applicant;
    }
    
    public String getDepartment() {
        return department;
    }
    
    public void setDepartment(String department) {
        this.department = department;
    }
    
    public Date getApplyTime() {
        return applyTime;
    }
    
    public void setApplyTime(Date applyTime) {
        this.applyTime = applyTime;
    }
    
    public Date getExpectedDate() {
        return expectedDate;
    }
    
    public void setExpectedDate(Date expectedDate) {
        this.expectedDate = expectedDate;
    }
    
    public Double getTotalAmount() {
        return totalAmount;
    }
    
    public void setTotalAmount(Double totalAmount) {
        this.totalAmount = totalAmount;
    }
    
    public Integer getStatus() {
        return status;
    }
    
    public void setStatus(Integer status) {
        this.status = status;
    }
    
    public String getReason() {
        return reason;
    }
    
    public void setReason(String reason) {
        this.reason = reason;
    }
    
    public String getNote() {
        return note;
    }
    
    public void setNote(String note) {
        this.note = note;
    }
    
    public String getFirstApprover() {
        return firstApprover;
    }
    
    public void setFirstApprover(String firstApprover) {
        this.firstApprover = firstApprover;
    }
    
    public Date getFirstApproveTime() {
        return firstApproveTime;
    }
    
    public void setFirstApproveTime(Date firstApproveTime) {
        this.firstApproveTime = firstApproveTime;
    }
    
    public String getFirstApproveOpinion() {
        return firstApproveOpinion;
    }
    
    public void setFirstApproveOpinion(String firstApproveOpinion) {
        this.firstApproveOpinion = firstApproveOpinion;
    }
    
    public String getFinalApprover() {
        return finalApprover;
    }
    
    public void setFinalApprover(String finalApprover) {
        this.finalApprover = finalApprover;
    }
    
    public Date getFinalApproveTime() {
        return finalApproveTime;
    }
    
    public void setFinalApproveTime(Date finalApproveTime) {
        this.finalApproveTime = finalApproveTime;
    }
    
    public String getFinalApproveOpinion() {
        return finalApproveOpinion;
    }
    
    public void setFinalApproveOpinion(String finalApproveOpinion) {
        this.finalApproveOpinion = finalApproveOpinion;
    }
    
    public Set<PurchaseRequestDetail> getDetails() {
        return details;
    }
    
    public void setDetails(Set<PurchaseRequestDetail> details) {
        this.details = details;
    }
}