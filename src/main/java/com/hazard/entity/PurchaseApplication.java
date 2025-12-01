package com.hazard.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "purchase_application")
public class PurchaseApplication {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "application_no", unique = true, nullable = false)
    private String applicationNo; // 申请单号

    @ManyToOne
    @JoinColumn(name = "chemical_id")
    private Chemical chemical; // 危化品

    @Column(name = "purchase_quantity", nullable = false)
    private Integer purchaseQuantity; // 采购数量

    @Column(name = "unit")
    private String unit; // 单位

    @Column(name = "application_reason")
    private String applicationReason; // 申请理由

    @ManyToOne
    @JoinColumn(name = "applicant_id")
    private User applicant; // 申请人

    @Column(name = "application_time")
    private Date applicationTime; // 申请时间

    @Column(name = "status")
    private Integer status; // 状态：0-待审批，1-安全员审批通过，2-负责人审批通过，3-已拒绝

    @Column(name = "safety_approver_id")
    private Long safetyApproverId; // 安全员审批人ID

    @Column(name = "safety_approve_time")
    private Date safetyApproveTime; // 安全员审批时间

    @Column(name = "safety_approve_comment")
    private String safetyApproveComment; // 安全员审批意见

    @Column(name = "manager_approver_id")
    private Long managerApproverId; // 负责人审批人ID

    @Column(name = "manager_approve_time")
    private Date managerApproveTime; // 负责人审批时间

    @Column(name = "manager_approve_comment")
    private String managerApproveComment; // 负责人审批意见

    // 省略 getter 和 setter 方法

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getApplicationNo() {
        return applicationNo;
    }

    public void setApplicationNo(String applicationNo) {
        this.applicationNo = applicationNo;
    }

    public Chemical getChemical() {
        return chemical;
    }

    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }

    public Integer getPurchaseQuantity() {
        return purchaseQuantity;
    }

    public void setPurchaseQuantity(Integer purchaseQuantity) {
        this.purchaseQuantity = purchaseQuantity;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getApplicationReason() {
        return applicationReason;
    }

    public void setApplicationReason(String applicationReason) {
        this.applicationReason = applicationReason;
    }

    public User getApplicant() {
        return applicant;
    }

    public void setApplicant(User applicant) {
        this.applicant = applicant;
    }

    public Date getApplicationTime() {
        return applicationTime;
    }

    public void setApplicationTime(Date applicationTime) {
        this.applicationTime = applicationTime;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Long getSafetyApproverId() {
        return safetyApproverId;
    }

    public void setSafetyApproverId(Long safetyApproverId) {
        this.safetyApproverId = safetyApproverId;
    }

    public Date getSafetyApproveTime() {
        return safetyApproveTime;
    }

    public void setSafetyApproveTime(Date safetyApproveTime) {
        this.safetyApproveTime = safetyApproveTime;
    }

    public String getSafetyApproveComment() {
        return safetyApproveComment;
    }

    public void setSafetyApproveComment(String safetyApproveComment) {
        this.safetyApproveComment = safetyApproveComment;
    }

    public Long getManagerApproverId() {
        return managerApproverId;
    }

    public void setManagerApproverId(Long managerApproverId) {
        this.managerApproverId = managerApproverId;
    }

    public Date getManagerApproveTime() {
        return managerApproveTime;
    }

    public void setManagerApproveTime(Date managerApproveTime) {
        this.managerApproveTime = managerApproveTime;
    }

    public String getManagerApproveComment() {
        return managerApproveComment;
    }

    public void setManagerApproveComment(String managerApproveComment) {
        this.managerApproveComment = managerApproveComment;
    }
}
