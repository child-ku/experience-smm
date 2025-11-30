package com.essm.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "training_requirement")
public class TrainingRequirement {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "title", nullable = false, length = 200)
    private String title;
    
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "training_type", nullable = false, length = 50)
    private String trainingType;
    
    @Column(name = "training_objective", columnDefinition = "TEXT")
    private String trainingObjective;
    
    @Column(name = "target_audience", length = 500)
    private String targetAudience;
    
    @Column(name = "expected_duration", columnDefinition = "INT")
    private Integer expectedDuration;
    
    @Column(name = "priority", length = 20)
    private String priority = "medium";
    
    @Column(name = "proposer_id", nullable = false)
    private Long proposerId;
    
    @Column(name = "department_id", nullable = false)
    private Long departmentId;
    
    @Column(name = "status", length = 20)
    private String status = "pending";
    
    @Column(name = "submit_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date submitTime = new Date();
    
    @Column(name = "approve_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date approveTime;
    
    @Column(name = "approver_id")
    private Long approverId;
    
    @Column(name = "approve_remark", columnDefinition = "TEXT")
    private String approveRemark;
    
    @Column(name = "create_time", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createTime = new Date();
    
    @Column(name = "update_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date updateTime = new Date();
    
    // 关联申请人
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "proposer_id", insertable = false, updatable = false)
    private User proposer;
    
    // 关联部门
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "department_id", insertable = false, updatable = false)
    private Department department;
    
    // 关联审批人
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "approver_id", insertable = false, updatable = false)
    private User approver;
    
    public TrainingRequirement() {}
    
    public TrainingRequirement(String title, String trainingType, Long proposerId, Long departmentId) {
        this.title = title;
        this.trainingType = trainingType;
        this.proposerId = proposerId;
        this.departmentId = departmentId;
    }
    
    @PreUpdate
    public void preUpdate() {
        this.updateTime = new Date();
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getTrainingType() {
        return trainingType;
    }
    
    public void setTrainingType(String trainingType) {
        this.trainingType = trainingType;
    }
    
    public String getTrainingObjective() {
        return trainingObjective;
    }
    
    public void setTrainingObjective(String trainingObjective) {
        this.trainingObjective = trainingObjective;
    }
    
    public String getTargetAudience() {
        return targetAudience;
    }
    
    public void setTargetAudience(String targetAudience) {
        this.targetAudience = targetAudience;
    }
    
    public Integer getExpectedDuration() {
        return expectedDuration;
    }
    
    public void setExpectedDuration(Integer expectedDuration) {
        this.expectedDuration = expectedDuration;
    }
    
    public String getPriority() {
        return priority;
    }
    
    public void setPriority(String priority) {
        this.priority = priority;
    }
    
    public Long getProposerId() {
        return proposerId;
    }
    
    public void setProposerId(Long proposerId) {
        this.proposerId = proposerId;
    }
    
    public Long getDepartmentId() {
        return departmentId;
    }
    
    public void setDepartmentId(Long departmentId) {
        this.departmentId = departmentId;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Date getSubmitTime() {
        return submitTime;
    }
    
    public void setSubmitTime(Date submitTime) {
        this.submitTime = submitTime;
    }
    
    public Date getApproveTime() {
        return approveTime;
    }
    
    public void setApproveTime(Date approveTime) {
        this.approveTime = approveTime;
    }
    
    public Long getApproverId() {
        return approverId;
    }
    
    public void setApproverId(Long approverId) {
        this.approverId = approverId;
    }
    
    public String getApproveRemark() {
        return approveRemark;
    }
    
    public void setApproveRemark(String approveRemark) {
        this.approveRemark = approveRemark;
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
    
    public User getProposer() {
        return proposer;
    }
    
    public void setProposer(User proposer) {
        this.proposer = proposer;
    }
    
    public Department getDepartment() {
        return department;
    }
    
    public void setDepartment(Department department) {
        this.department = department;
    }
    
    public User getApprover() {
        return approver;
    }
    
    public void setApprover(User approver) {
        this.approver = approver;
    }
}