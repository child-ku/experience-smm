package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

/**
 * 供应商实体类
 */
@Entity
@Table(name = "supplier_info")
public class Supplier implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "supplier_name", nullable = false, length = 200)
    private String supplierName; // 供应商名称
    
    @Column(name = "contact_person", length = 50)
    private String contactPerson; // 联系人
    
    @Column(name = "contact_phone", length = 20)
    private String contactPhone; // 联系电话
    
    @Column(name = "email", length = 100)
    private String email; // 邮箱
    
    @Column(name = "address", length = 500)
    private String address; // 地址
    
    @Column(name = "business_license", length = 200)
    private String businessLicense; // 营业执照编号
    
    @Column(name = "hazardous_permit", length = 200)
    private String hazardousPermit; // 危化品经营许可证号
    
    @Column(name = "credit_rating", length = 20)
    private String creditRating; // 信用等级
    
    @Column(name = "cooperation_start_time")
    private Date cooperationStartTime; // 合作开始时间
    
    @Column(name = "remark", length = 500)
    private String remark; // 备注
    
    @Column(name = "status")
    private Integer status = 1; // 1:合作 0:暂停合作
    
    @Column(name = "creator", length = 50)
    private String creator; // 创建人
    
    @Column(name = "create_time")
    private Date createTime; // 创建时间
    
    // getter和setter方法
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getSupplierName() {
        return supplierName;
    }
    
    public void setSupplierName(String supplierName) {
        this.supplierName = supplierName;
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
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getAddress() {
        return address;
    }
    
    public void setAddress(String address) {
        this.address = address;
    }
    
    public String getBusinessLicense() {
        return businessLicense;
    }
    
    public void setBusinessLicense(String businessLicense) {
        this.businessLicense = businessLicense;
    }
    
    public String getHazardousPermit() {
        return hazardousPermit;
    }
    
    public void setHazardousPermit(String hazardousPermit) {
        this.hazardousPermit = hazardousPermit;
    }
    
    public String getCreditRating() {
        return creditRating;
    }
    
    public void setCreditRating(String creditRating) {
        this.creditRating = creditRating;
    }
    
    public Date getCooperationStartTime() {
        return cooperationStartTime;
    }
    
    public void setCooperationStartTime(Date cooperationStartTime) {
        this.cooperationStartTime = cooperationStartTime;
    }
    
    public String getRemark() {
        return remark;
    }
    
    public void setRemark(String remark) {
        this.remark = remark;
    }
    
    public Integer getStatus() {
        return status;
    }
    
    public void setStatus(Integer status) {
        this.status = status;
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
}