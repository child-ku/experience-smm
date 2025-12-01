package com.hazard.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "inventory")
public class Inventory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "chemical_id")
    private Chemical chemical; // 危化品

    @Column(name = "batch_number")
    private String batchNumber; // 批号

    @Column(name = "current_quantity", nullable = false)
    private Integer currentQuantity; // 当前数量

    @Column(name = "minimum_quantity")
    private Integer minimumQuantity; // 最低库存

    @Column(name = "unit")
    private String unit; // 单位

    @Column(name = "validity_date")
    private Date validityDate; // 有效期

    @Column(name = "storage_location")
    private String storageLocation; // 存储位置

    @Column(name = "qr_code_path")
    private String qrCodePath; // 二维码路径

    @Column(name = "supplier_id")
    private Long supplierId; // 供应商ID

    @Column(name = "inbound_time")
    private Date inboundTime; // 入库时间

    @Column(name = "inbound_operator")
    private String inboundOperator; // 入库操作员

    @Column(name = "last_update_time")
    private Date lastUpdateTime; // 最后更新时间

    // 省略 getter 和 setter 方法

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Chemical getChemical() {
        return chemical;
    }

    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }

    public String getBatchNumber() {
        return batchNumber;
    }

    public void setBatchNumber(String batchNumber) {
        this.batchNumber = batchNumber;
    }

    public Integer getCurrentQuantity() {
        return currentQuantity;
    }

    public void setCurrentQuantity(Integer currentQuantity) {
        this.currentQuantity = currentQuantity;
    }

    public Integer getMinimumQuantity() {
        return minimumQuantity;
    }

    public void setMinimumQuantity(Integer minimumQuantity) {
        this.minimumQuantity = minimumQuantity;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public Date getValidityDate() {
        return validityDate;
    }

    public void setValidityDate(Date validityDate) {
        this.validityDate = validityDate;
    }

    public String getStorageLocation() {
        return storageLocation;
    }

    public void setStorageLocation(String storageLocation) {
        this.storageLocation = storageLocation;
    }

    public String getQrCodePath() {
        return qrCodePath;
    }

    public void setQrCodePath(String qrCodePath) {
        this.qrCodePath = qrCodePath;
    }

    public Long getSupplierId() {
        return supplierId;
    }

    public void setSupplierId(Long supplierId) {
        this.supplierId = supplierId;
    }

    public Date getInboundTime() {
        return inboundTime;
    }

    public void setInboundTime(Date inboundTime) {
        this.inboundTime = inboundTime;
    }

    public String getInboundOperator() {
        return inboundOperator;
    }

    public void setInboundOperator(String inboundOperator) {
        this.inboundOperator = inboundOperator;
    }

    public Date getLastUpdateTime() {
        return lastUpdateTime;
    }

    public void setLastUpdateTime(Date lastUpdateTime) {
        this.lastUpdateTime = lastUpdateTime;
    }
}
