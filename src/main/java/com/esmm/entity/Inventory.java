package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

/**
 * 库存信息实体类
 */
@Entity
@Table(name = "inventory_info")
public class Inventory implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "batch_no", length = 50)
    private String batchNo; // 批次号
    
    @Column(name = "current_quantity", nullable = false)
    private Double currentQuantity; // 当前数量
    
    @Column(name = "unit", nullable = false, length = 20)
    private String unit; // 单位
    
    @Column(name = "min_quantity")
    private Double minQuantity; // 最小库存量（预警值）
    
    @Column(name = "warehouse_location", length = 100)
    private String warehouseLocation; // 仓库位置
    
    @Column(name = "storage_condition", length = 500)
    private String storageCondition; // 存储条件
    
    @Column(name = "production_date")
    private Date productionDate; // 生产日期
    
    @Column(name = "expiry_date")
    private Date expiryDate; // 有效期
    
    @Column(name = "supplier_id")
    private Long supplierId; // 供应商ID
    
    @Column(name = "supplier_name", length = 200)
    private String supplierName; // 供应商名称
    
    @Column(name = "inbound_date")
    private Date inboundDate; // 入库日期
    
    @Column(name = "status")
    private Integer status = 1; // 状态：1-在库 2-过期 3-已用完
    
    @Column(name = "last_update_time")
    private Date lastUpdateTime; // 最后更新时间
    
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
    
    public String getBatchNo() {
        return batchNo;
    }
    
    public void setBatchNo(String batchNo) {
        this.batchNo = batchNo;
    }
    
    public Double getCurrentQuantity() {
        return currentQuantity;
    }
    
    public void setCurrentQuantity(Double currentQuantity) {
        this.currentQuantity = currentQuantity;
    }
    
    public String getUnit() {
        return unit;
    }
    
    public void setUnit(String unit) {
        this.unit = unit;
    }
    
    public Double getMinQuantity() {
        return minQuantity;
    }
    
    public void setMinQuantity(Double minQuantity) {
        this.minQuantity = minQuantity;
    }
    
    public String getWarehouseLocation() {
        return warehouseLocation;
    }
    
    public void setWarehouseLocation(String warehouseLocation) {
        this.warehouseLocation = warehouseLocation;
    }
    
    public String getStorageCondition() {
        return storageCondition;
    }
    
    public void setStorageCondition(String storageCondition) {
        this.storageCondition = storageCondition;
    }
    
    public Date getProductionDate() {
        return productionDate;
    }
    
    public void setProductionDate(Date productionDate) {
        this.productionDate = productionDate;
    }
    
    public Date getExpiryDate() {
        return expiryDate;
    }
    
    public void setExpiryDate(Date expiryDate) {
        this.expiryDate = expiryDate;
    }
    
    public Long getSupplierId() {
        return supplierId;
    }
    
    public void setSupplierId(Long supplierId) {
        this.supplierId = supplierId;
    }
    
    public String getSupplierName() {
        return supplierName;
    }
    
    public void setSupplierName(String supplierName) {
        this.supplierName = supplierName;
    }
    
    public Date getInboundDate() {
        return inboundDate;
    }
    
    public void setInboundDate(Date inboundDate) {
        this.inboundDate = inboundDate;
    }
    
    public Integer getStatus() {
        return status;
    }
    
    public void setStatus(Integer status) {
        this.status = status;
    }
    
    public Date getLastUpdateTime() {
        return lastUpdateTime;
    }
    
    public void setLastUpdateTime(Date lastUpdateTime) {
        this.lastUpdateTime = lastUpdateTime;
    }
    
    public Chemical getChemical() {
        return chemical;
    }
    
    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }
}