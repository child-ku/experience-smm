package com.hazardous.chemical.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "chemical")
public class Chemical {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "cas_number", unique = true, nullable = false, length = 50)
    private String casNumber;

    @Column(name = "chinese_name", nullable = false, length = 200)
    private String chineseName;

    @Column(name = "english_name", length = 200)
    private String englishName;

    @Column(name = "molecular_formula", length = 100)
    private String molecularFormula;

    @Column(name = "danger_classification", nullable = false, length = 100)
    private String dangerClassification;

    @Column(name = "storage_requirements", columnDefinition = "TEXT")
    private String storageRequirements;

    @Column(name = "emergency_plan", columnDefinition = "TEXT")
    private String emergencyPlan;

    @Column(name = "msds_file_path", length = 500)
    private String msdsFilePath;

    @Column(name = "msds_version", length = 20)
    private String msdsVersion;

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

    public String getCasNumber() {
        return casNumber;
    }

    public void setCasNumber(String casNumber) {
        this.casNumber = casNumber;
    }

    public String getChineseName() {
        return chineseName;
    }

    public void setChineseName(String chineseName) {
        this.chineseName = chineseName;
    }

    public String getEnglishName() {
        return englishName;
    }

    public void setEnglishName(String englishName) {
        this.englishName = englishName;
    }

    public String getMolecularFormula() {
        return molecularFormula;
    }

    public void setMolecularFormula(String molecularFormula) {
        this.molecularFormula = molecularFormula;
    }

    public String getDangerClassification() {
        return dangerClassification;
    }

    public void setDangerClassification(String dangerClassification) {
        this.dangerClassification = dangerClassification;
    }

    public String getStorageRequirements() {
        return storageRequirements;
    }

    public void setStorageRequirements(String storageRequirements) {
        this.storageRequirements = storageRequirements;
    }

    public String getEmergencyPlan() {
        return emergencyPlan;
    }

    public void setEmergencyPlan(String emergencyPlan) {
        this.emergencyPlan = emergencyPlan;
    }

    public String getMsdsFilePath() {
        return msdsFilePath;
    }

    public void setMsdsFilePath(String msdsFilePath) {
        this.msdsFilePath = msdsFilePath;
    }

    public String getMsdsVersion() {
        return msdsVersion;
    }

    public void setMsdsVersion(String msdsVersion) {
        this.msdsVersion = msdsVersion;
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
