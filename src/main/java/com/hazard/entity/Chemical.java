package com.hazard.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "chemical")
public class Chemical {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "cas_number", unique = true, nullable = false)
    private String casNumber; // CAS号

    @Column(name = "chinese_name", nullable = false)
    private String chineseName; // 中文名称

    @Column(name = "english_name")
    private String englishName; // 英文名称

    @Column(name = "molecular_formula")
    private String molecularFormula; // 分子式

    @Column(name = "hazard_category")
    private String hazardCategory; // 危险性分类（易燃、易爆、腐蚀、有毒等）

    @Column(name = "storage_temperature")
    private String storageTemperature; // 存储温度要求

    @Column(name = "storage_humidity")
    private String storageHumidity; // 存储湿度要求

    @Column(name = "ventilation_requirement")
    private String ventilationRequirement; // 通风要求

    @Column(name = "other_requirements")
    private String otherRequirements; // 其他存储要求

    @Column(name = "emergency_procedure")
    private String emergencyProcedure; // 应急处理预案

    @Column(name = "msds_file_path")
    private String msdsFilePath; // MSDS文件路径

    @Column(name = "msds_version")
    private String msdsVersion; // MSDS版本

    @Column(name = "create_time")
    private Date createTime; // 创建时间

    @Column(name = "update_time")
    private Date updateTime; // 更新时间

    @Column(name = "creator")
    private String creator; // 创建人

    // 省略 getter 和 setter 方法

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

    public String getHazardCategory() {
        return hazardCategory;
    }

    public void setHazardCategory(String hazardCategory) {
        this.hazardCategory = hazardCategory;
    }

    public String getStorageTemperature() {
        return storageTemperature;
    }

    public void setStorageTemperature(String storageTemperature) {
        this.storageTemperature = storageTemperature;
    }

    public String getStorageHumidity() {
        return storageHumidity;
    }

    public void setStorageHumidity(String storageHumidity) {
        this.storageHumidity = storageHumidity;
    }

    public String getVentilationRequirement() {
        return ventilationRequirement;
    }

    public void setVentilationRequirement(String ventilationRequirement) {
        this.ventilationRequirement = ventilationRequirement;
    }

    public String getOtherRequirements() {
        return otherRequirements;
    }

    public void setOtherRequirements(String otherRequirements) {
        this.otherRequirements = otherRequirements;
    }

    public String getEmergencyProcedure() {
        return emergencyProcedure;
    }

    public void setEmergencyProcedure(String emergencyProcedure) {
        this.emergencyProcedure = emergencyProcedure;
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

    public String getCreator() {
        return creator;
    }

    public void setCreator(String creator) {
        this.creator = creator;
    }
}
