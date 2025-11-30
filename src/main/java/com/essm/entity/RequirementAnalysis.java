package com.essm.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "requirement_analysis")
public class RequirementAnalysis {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "title", nullable = false, length = 200)
    private String title;
    
    @Column(name = "analysis_period", length = 100)
    private String analysisPeriod;
    
    @Column(name = "total_requirements", columnDefinition = "INT DEFAULT 0")
    private Integer totalRequirements = 0;
    
    @Column(name = "approved_requirements", columnDefinition = "INT DEFAULT 0")
    private Integer approvedRequirements = 0;
    
    @Column(name = "pending_requirements", columnDefinition = "INT DEFAULT 0")
    private Integer pendingRequirements = 0;
    
    @Column(name = "rejected_requirements", columnDefinition = "INT DEFAULT 0")
    private Integer rejectedRequirements = 0;
    
    @Column(name = "analysis_by_type", columnDefinition = "TEXT")
    private String analysisByType;
    
    @Column(name = "analysis_by_department", columnDefinition = "TEXT")
    private String analysisByDepartment;
    
    @Column(name = "analysis_by_priority", columnDefinition = "TEXT")
    private String analysisByPriority;
    
    @Column(name = "key_findings", columnDefinition = "TEXT")
    private String keyFindings;
    
    @Column(name = "recommendations", columnDefinition = "TEXT")
    private String recommendations;
    
    @Column(name = "analyst_id", nullable = false)
    private Long analystId;
    
    @Column(name = "create_time", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createTime = new Date();
    
    @Column(name = "update_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date updateTime = new Date();
    
    // 关联分析员
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "analyst_id", insertable = false, updatable = false)
    private User analyst;
    
    public RequirementAnalysis() {}
    
    public RequirementAnalysis(String title, Long analystId) {
        this.title = title;
        this.analystId = analystId;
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
    
    public String getAnalysisPeriod() {
        return analysisPeriod;
    }
    
    public void setAnalysisPeriod(String analysisPeriod) {
        this.analysisPeriod = analysisPeriod;
    }
    
    public Integer getTotalRequirements() {
        return totalRequirements;
    }
    
    public void setTotalRequirements(Integer totalRequirements) {
        this.totalRequirements = totalRequirements;
    }
    
    public Integer getApprovedRequirements() {
        return approvedRequirements;
    }
    
    public void setApprovedRequirements(Integer approvedRequirements) {
        this.approvedRequirements = approvedRequirements;
    }
    
    public Integer getPendingRequirements() {
        return pendingRequirements;
    }
    
    public void setPendingRequirements(Integer pendingRequirements) {
        this.pendingRequirements = pendingRequirements;
    }
    
    public Integer getRejectedRequirements() {
        return rejectedRequirements;
    }
    
    public void setRejectedRequirements(Integer rejectedRequirements) {
        this.rejectedRequirements = rejectedRequirements;
    }
    
    public String getAnalysisByType() {
        return analysisByType;
    }
    
    public void setAnalysisByType(String analysisByType) {
        this.analysisByType = analysisByType;
    }
    
    public String getAnalysisByDepartment() {
        return analysisByDepartment;
    }
    
    public void setAnalysisByDepartment(String analysisByDepartment) {
        this.analysisByDepartment = analysisByDepartment;
    }
    
    public String getAnalysisByPriority() {
        return analysisByPriority;
    }
    
    public void setAnalysisByPriority(String analysisByPriority) {
        this.analysisByPriority = analysisByPriority;
    }
    
    public String getKeyFindings() {
        return keyFindings;
    }
    
    public void setKeyFindings(String keyFindings) {
        this.keyFindings = keyFindings;
    }
    
    public String getRecommendations() {
        return recommendations;
    }
    
    public void setRecommendations(String recommendations) {
        this.recommendations = recommendations;
    }
    
    public Long getAnalystId() {
        return analystId;
    }
    
    public void setAnalystId(Long analystId) {
        this.analystId = analystId;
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
    
    public User getAnalyst() {
        return analyst;
    }
    
    public void setAnalyst(User analyst) {
        this.analyst = analyst;
    }
}