package com.esmm.training.model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "training_demand")
public class TrainingDemand {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "demand_type")
    private String demandType; // 需求类型：个人需求/部门需求

    @Column(name = "department")
    private String department; // 部门

    @Column(name = "employee_name")
    private String employeeName; // 员工姓名

    @Column(name = "employee_id")
    private String employeeId; // 员工ID

    @Column(name = "training_topic")
    private String trainingTopic; // 培训主题

    @Column(name = "training_content")
    private String trainingContent; // 培训内容

    @Column(name = "training_purpose")
    private String trainingPurpose; // 培训目的

    @Column(name = "expected_effect")
    private String expectedEffect; // 预期效果

    @Column(name = "proposed_time")
    private Date proposedTime; // 提出时间

    @Column(name = "status")
    private String status; // 状态：待审批/已批准/已拒绝

    @Column(name = "approval_comment")
    private String approvalComment; // 审批意见

    @Column(name = "approved_time")
    private Date approvedTime; // 审批时间

    // Getters and Setters

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getDemandType() {
        return demandType;
    }

    public void setDemandType(String demandType) {
        this.demandType = demandType;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getEmployeeName() {
        return employeeName;
    }

    public void setEmployeeName(String employeeName) {
        this.employeeName = employeeName;
    }

    public String getEmployeeId() {
        return employeeId;
    }

    public void setEmployeeId(String employeeId) {
        this.employeeId = employeeId;
    }

    public String getTrainingTopic() {
        return trainingTopic;
    }

    public void setTrainingTopic(String trainingTopic) {
        this.trainingTopic = trainingTopic;
    }

    public String getTrainingContent() {
        return trainingContent;
    }

    public void setTrainingContent(String trainingContent) {
        this.trainingContent = trainingContent;
    }

    public String getTrainingPurpose() {
        return trainingPurpose;
    }

    public void setTrainingPurpose(String trainingPurpose) {
        this.trainingPurpose = trainingPurpose;
    }

    public String getExpectedEffect() {
        return expectedEffect;
    }

    public void setExpectedEffect(String expectedEffect) {
        this.expectedEffect = expectedEffect;
    }

    public Date getProposedTime() {
        return proposedTime;
    }

    public void setProposedTime(Date proposedTime) {
        this.proposedTime = proposedTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getApprovalComment() {
        return approvalComment;
    }

    public void setApprovalComment(String approvalComment) {
        this.approvalComment = approvalComment;
    }

    public Date getApprovedTime() {
        return approvedTime;
    }

    public void setApprovedTime(Date approvedTime) {
        this.approvedTime = approvedTime;
    }
}
