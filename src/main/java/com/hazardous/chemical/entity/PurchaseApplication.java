package com.hazardous.chemical.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "purchase_application")
public class PurchaseApplication {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "applicant_id", nullable = false)
    private User applicant;

    @ManyToOne
    @JoinColumn(name = "chemical_id", nullable = false)
    private Chemical chemical;

    @ManyToOne
    @JoinColumn(name = "supplier_id")
    private Supplier supplier;

    @Column(name = "quantity", nullable = false)
    private Double quantity;

    @Column(name = "unit", nullable = false, length = 20)
    private String unit;

    @Column(name = "purpose", columnDefinition = "TEXT")
    private String purpose;

    @Column(name = "status", nullable = false, length = 20)
    private String status;

    @Column(name = "safety_officer_approval")
    private Boolean safetyOfficerApproval;

    @Column(name = "safety_officer_comment", columnDefinition = "TEXT")
    private String safetyOfficerComment;

    @ManyToOne
    @JoinColumn(name = "safety_officer_id")
    private User safetyOfficer;

    @Column(name = "safety_officer_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date safetyOfficerTime;

    @Column(name = "manager_approval")
    private Boolean managerApproval;

    @Column(name = "manager_comment", columnDefinition = "TEXT")
    private String managerComment;

    @ManyToOne
    @JoinColumn(name = "manager_id")
    private User manager;

    @Column(name = "manager_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date managerTime;

    @Column(name = "create_time", nullable = false, updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createTime;

    @Column(name = "update_time", nullable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date updateTime;

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public User getApplicant() {
        return applicant;
    }

    public void setApplicant(User applicant) {
        this.applicant = applicant;
    }

    public Chemical getChemical() {
        return chemical;
    }

    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }

    public Supplier getSupplier() {
        return supplier;
    }

    public void setSupplier(Supplier supplier) {
        this.supplier = supplier;
    }

    public Double getQuantity() {
        return quantity;
    }

    public void setQuantity(Double quantity) {
        this.quantity = quantity;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public String getPurpose() {
        return purpose;
    }

    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Boolean getSafetyOfficerApproval() {
        return safetyOfficerApproval;
    }

    public void setSafetyOfficerApproval(Boolean safetyOfficerApproval) {
        this.safetyOfficerApproval = safetyOfficerApproval;
    }

    public String getSafetyOfficerComment() {
        return safetyOfficerComment;
    }

    public void setSafetyOfficerComment(String safetyOfficerComment) {
        this.safetyOfficerComment = safetyOfficerComment;
    }

    public User getSafetyOfficer() {
        return safetyOfficer;
    }

    public void setSafetyOfficer(User safetyOfficer) {
        this.safetyOfficer = safetyOfficer;
    }

    public Date getSafetyOfficerTime() {
        return safetyOfficerTime;
    }

    public void setSafetyOfficerTime(Date safetyOfficerTime) {
        this.safetyOfficerTime = safetyOfficerTime;
    }

    public Boolean getManagerApproval() {
        return managerApproval;
    }

    public void setManagerApproval(Boolean managerApproval) {
        this.managerApproval = managerApproval;
    }

    public String getManagerComment() {
        return managerComment;
    }

    public void setManagerComment(String managerComment) {
        this.managerComment = managerComment;
    }

    public User getManager() {
        return manager;
    }

    public void setManager(User manager) {
        this.manager = manager;
    }

    public Date getManagerTime() {
        return managerTime;
    }

    public void setManagerTime(Date managerTime) {
        this.managerTime = managerTime;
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
}
