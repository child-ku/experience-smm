package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

/**
 * 库存变动记录实体类
 */
@Entity
@Table(name = "inventory_record")
public class InventoryRecord implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "record_no", length = 50)
    private String recordNo; // 记录编号
    
    @Column(name = "operation_type", nullable = false)
    private Integer operationType; // 操作类型：1-入库 2-出库 3-盘盈 4-盘亏
    
    @Column(name = "quantity", nullable = false)
    private Double quantity; // 变动数量
    
    @Column(name = "unit", length = 20)
    private String unit; // 单位
    
    @Column(name = "operation_time")
    private Date operationTime; // 操作时间
    
    @Column(name = "operator", length = 50)
    private String operator; // 操作人
    
    @Column(name = "reason", length = 500)
    private String reason; // 操作原因
    
    @Column(name = "related_no", length = 50)
    private String relatedNo; // 关联单号（采购单号、申请单号等）
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "inventory_id", nullable = false)
    private Inventory inventory; // 关联的库存记录
    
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
    
    public String getRecordNo() {
        return recordNo;
    }
    
    public void setRecordNo(String recordNo) {
        this.recordNo = recordNo;
    }
    
    public Integer getOperationType() {
        return operationType;
    }
    
    public void setOperationType(Integer operationType) {
        this.operationType = operationType;
    }
    
    public Double getQuantity() {
        return quantity;
    }
    
    public void setQuantity(Double quantity) {
        this.quantity = quantity;
    }
    
    public String getUnit() {
        return unit;
    }
    
    public void setUnit(String unit) {
        this.unit = unit;
    }
    
    public Date getOperationTime() {
        return operationTime;
    }
    
    public void setOperationTime(Date operationTime) {
        this.operationTime = operationTime;
    }
    
    public String getOperator() {
        return operator;
    }
    
    public void setOperator(String operator) {
        this.operator = operator;
    }
    
    public String getReason() {
        return reason;
    }
    
    public void setReason(String reason) {
        this.reason = reason;
    }
    
    public String getRelatedNo() {
        return relatedNo;
    }
    
    public void setRelatedNo(String relatedNo) {
        this.relatedNo = relatedNo;
    }
    
    public Inventory getInventory() {
        return inventory;
    }
    
    public void setInventory(Inventory inventory) {
        this.inventory = inventory;
    }
    
    public Chemical getChemical() {
        return chemical;
    }
    
    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }
}