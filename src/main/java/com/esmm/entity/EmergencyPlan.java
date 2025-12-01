package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

/**
 * 应急处理预案实体类
 */
@Entity
@Table(name = "emergency_plan")
public class EmergencyPlan implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "plan_name", nullable = false, length = 200)
    private String planName; // 预案名称
    
    @Column(name = "emergency_type", nullable = false, length = 100)
    private String emergencyType; // 应急类型：泄漏、火灾、爆炸等
    
    @Column(name = "detection_methods", length = 500)
    private String detectionMethods; // 检测方法
    
    @Column(name = "emergency_measures", length = 2000)
    private String emergencyMeasures; // 应急措施
    
    @Column(name = "personal_protection", length = 1000)
    private String personalProtection; // 个人防护
    
    @Column(name = "environmental_protection", length = 1000)
    private String environmentalProtection; // 环境保护措施
    
    @Column(name = "disposal_methods", length = 1000)
    private String disposalMethods; // 处置方法
    
    @Column(name = "contact_person", length = 50)
    private String contactPerson; // 联系人
    
    @Column(name = "contact_phone", length = 20)
    private String contactPhone; // 联系电话
    
    @Column(name = "last_update_time")
    private Date lastUpdateTime; // 最后更新时间
    
    @Column(name = "creator", length = 50)
    private String creator; // 创建人
    
    @Column(name = "status")
    private Integer status = 1; // 1:启用 0:禁用
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "chemical_id", nullable = false)
    private Chemical chemical; // 关联的危化品
    
    // getter和setter方法
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getPlanName() {
        return planName;
    }
    
    public void setPlanName(String planName) {
        this.planName = planName;
    }
    
    public String getEmergencyType() {
        return emergencyType;
    }
    
    public void setEmergencyType(String emergencyType) {
        this.emergencyType = emergencyType;
    }
    
    public String getDetectionMethods() {
        return detectionMethods;
    }
    
    public void setDetectionMethods(String detectionMethods) {
        this.detectionMethods = detectionMethods;
    }
    
    public String getEmergencyMeasures() {
        return emergencyMeasures;
    }
    
    public void setEmergencyMeasures(String emergencyMeasures) {
        this.emergencyMeasures = emergencyMeasures;
    }
    
    public String getPersonalProtection() {
        return personalProtection;
    }
    
    public void setPersonalProtection(String personalProtection) {
        this.personalProtection = personalProtection;
    }
    
    public String getEnvironmentalProtection() {
        return environmentalProtection;
    }
    
    public void setEnvironmentalProtection(String environmentalProtection) {
        this.environmentalProtection = environmentalProtection;
    }
    
    public String getDisposalMethods() {
        return disposalMethods;
    }
    
    public void setDisposalMethods(String disposalMethods) {
        this.disposalMethods = disposalMethods;
    }
    
    public String getContactPerson() {
        return contactPerson;
    }
    
    public void setContactPerson(String contactPerson) {
        this.contactPerson = contactPerson;
    }
    
    public String getContactPhone() {
        return contactPhone;
    }
    
    public void setContactPhone(String contactPhone) {
        this.contactPhone = contactPhone;
    }
    
    public Date getLastUpdateTime() {
        return lastUpdateTime;
    }
    
    public void setLastUpdateTime(Date lastUpdateTime) {
        this.lastUpdateTime = lastUpdateTime;
    }
    
    public String getCreator() {
        return creator;
    }
    
    public void setCreator(String creator) {
        this.creator = creator;
    }
    
    public Integer getStatus() {
        return status;
    }
    
    public void setStatus(Integer status) {
        this.status = status;
    }
    
    public Chemical getChemical() {
        return chemical;
    }
    
    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }
}