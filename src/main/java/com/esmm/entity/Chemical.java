package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;
import java.util.Set;

/**
 * 危化品实体类
 */
@Entity
@Table(name = "chemical_info")
public class Chemical implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "cas_number", length = 50, unique = true)
    private String casNumber; // CAS号
    
    @Column(name = "chinese_name", nullable = false, length = 200)
    private String chineseName; // 中文名称
    
    @Column(name = "english_name", length = 200)
    private String englishName; // 英文名称
    
    @Column(name = "molecular_formula", length = 100)
    private String molecularFormula; // 分子式
    
    @Column(name = "molecular_weight")
    private Double molecularWeight; // 分子量
    
    @Column(name = "hazardous_classification", length = 200)
    private String hazardousClassification; // 危险性分类
    
    @Column(name = "physical_properties", length = 500)
    private String physicalProperties; // 物理性质
    
    @Column(name = "chemical_properties", length = 500)
    private String chemicalProperties; // 化学性质
    
    @Column(name = "toxicity", length = 500)
    private String toxicity; // 毒性
    
    @Column(name = "first_aid_measures", length = 500)
    private String firstAidMeasures; // 急救措施
    
    @Column(name = "fire_fighting_measures", length = 500)
    private String fireFightingMeasures; // 消防措施
    
    @Column(name = "danger_label", length = 200)
    private String dangerLabel; // 危险标签
    
    @Column(name = "un_number", length = 50)
    private String unNumber; // UN编号
    
    @Column(name = "packing_group", length = 50)
    private String packingGroup; // 包装类别
    
    @Column(name = "storage_temperature")
    private String storageTemperature; // 存储温度
    
    @Column(name = "storage_humidity")
    private String storageHumidity; // 存储湿度
    
    @Column(name = "ventilation_requirement", length = 200)
    private String ventilationRequirement; // 通风要求
    
    @Column(name = "other_requirements", length = 500)
    private String otherRequirements; // 其他要求
    
    @Column(name = "shelf_life")
    private Integer shelfLife; // 保质期（月）
    
    @Column(name = "qrcode_path", length = 200)
    private String qrcodePath; // 二维码路径
    
    @Column(name = "creator", length = 50)
    private String creator; // 创建人
    
    @Column(name = "create_time")
    private Date createTime; // 创建时间
    
    @Column(name = "update_time")
    private Date updateTime; // 更新时间
    
    @Column(name = "status")
    private Integer status = 1; // 1:启用 0:禁用
    
    // 关联MSDS文件
    @OneToMany(mappedBy = "chemical", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<MsdsFile> msdsFiles;
    
    // 关联应急处理预案
    @OneToMany(mappedBy = "chemical", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<EmergencyPlan> emergencyPlans;
    
    // getter和setter方法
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
    
    public Double getMolecularWeight() {
        return molecularWeight;
    }
    
    public void setMolecularWeight(Double molecularWeight) {
        this.molecularWeight = molecularWeight;
    }
    
    public String getHazardousClassification() {
        return hazardousClassification;
    }
    
    public void setHazardousClassification(String hazardousClassification) {
        this.hazardousClassification = hazardousClassification;
    }
    
    public String getPhysicalProperties() {
        return physicalProperties;
    }
    
    public void setPhysicalProperties(String physicalProperties) {
        this.physicalProperties = physicalProperties;
    }
    
    public String getChemicalProperties() {
        return chemicalProperties;
    }
    
    public void setChemicalProperties(String chemicalProperties) {
        this.chemicalProperties = chemicalProperties;
    }
    
    public String getToxicity() {
        return toxicity;
    }
    
    public void setToxicity(String toxicity) {
        this.toxicity = toxicity;
    }
    
    public String getFirstAidMeasures() {
        return firstAidMeasures;
    }
    
    public void setFirstAidMeasures(String firstAidMeasures) {
        this.firstAidMeasures = firstAidMeasures;
    }
    
    public String getFireFightingMeasures() {
        return fireFightingMeasures;
    }
    
    public void setFireFightingMeasures(String fireFightingMeasures) {
        this.fireFightingMeasures = fireFightingMeasures;
    }
    
    public String getDangerLabel() {
        return dangerLabel;
    }
    
    public void setDangerLabel(String dangerLabel) {
        this.dangerLabel = dangerLabel;
    }
    
    public String getUnNumber() {
        return unNumber;
    }
    
    public void setUnNumber(String unNumber) {
        this.unNumber = unNumber;
    }
    
    public String getPackingGroup() {
        return packingGroup;
    }
    
    public void setPackingGroup(String packingGroup) {
        this.packingGroup = packingGroup;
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
    
    public Integer getShelfLife() {
        return shelfLife;
    }
    
    public void setShelfLife(Integer shelfLife) {
        this.shelfLife = shelfLife;
    }
    
    public String getQrcodePath() {
        return qrcodePath;
    }
    
    public void setQrcodePath(String qrcodePath) {
        this.qrcodePath = qrcodePath;
    }
    
    public String getCreator() {
        return creator;
    }
    
    public void setCreator(String creator) {
        this.creator = creator;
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
    
    public Integer getStatus() {
        return status;
    }
    
    public void setStatus(Integer status) {
        this.status = status;
    }
    
    public Set<MsdsFile> getMsdsFiles() {
        return msdsFiles;
    }
    
    public void setMsdsFiles(Set<MsdsFile> msdsFiles) {
        this.msdsFiles = msdsFiles;
    }
    
    public Set<EmergencyPlan> getEmergencyPlans() {
        return emergencyPlans;
    }
    
    public void setEmergencyPlans(Set<EmergencyPlan> emergencyPlans) {
        this.emergencyPlans = emergencyPlans;
    }
}