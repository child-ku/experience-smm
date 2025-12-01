package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;

/**
 * 采购申请明细实体类
 */
@Entity
@Table(name = "purchase_request_detail")
public class PurchaseRequestDetail implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "chemical_name", nullable = false, length = 200)
    private String chemicalName; // 危化品名称
    
    @Column(name = "cas_number", length = 50)
    private String casNumber; // CAS号
    
    @Column(name = "specification", length = 100)
    private String specification; // 规格
    
    @Column(name = "unit", length = 20)
    private String unit; // 单位
    
    @Column(name = "quantity", nullable = false)
    private Double quantity; // 数量
    
    @Column(name = "unit_price")
    private Double unitPrice; // 单价
    
    @Column(name = "amount")
    private Double amount; // 金额
    
    @Column(name = "purpose", length = 500)
    private String purpose; // 用途
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "request_id", nullable = false)
    private PurchaseRequest purchaseRequest; // 关联的采购申请
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "chemical_id")
    private Chemical chemical; // 关联的危化品
    
    // getter和setter方法
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getChemicalName() {
        return chemicalName;
    }
    
    public void setChemicalName(String chemicalName) {
        this.chemicalName = chemicalName;
    }
    
    public String getCasNumber() {
        return casNumber;
    }
    
    public void setCasNumber(String casNumber) {
        this.casNumber = casNumber;
    }
    
    public String getSpecification() {
        return specification;
    }
    
    public void setSpecification(String specification) {
        this.specification = specification;
    }
    
    public String getUnit() {
        return unit;
    }
    
    public void setUnit(String unit) {
        this.unit = unit;
    }
    
    public Double getQuantity() {
        return quantity;
    }
    
    public void setQuantity(Double quantity) {
        this.quantity = quantity;
    }
    
    public Double getUnitPrice() {
        return unitPrice;
    }
    
    public void setUnitPrice(Double unitPrice) {
        this.unitPrice = unitPrice;
    }
    
    public Double getAmount() {
        return amount;
    }
    
    public void setAmount(Double amount) {
        this.amount = amount;
    }
    
    public String getPurpose() {
        return purpose;
    }
    
    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }
    
    public PurchaseRequest getPurchaseRequest() {
        return purchaseRequest;
    }
    
    public void setPurchaseRequest(PurchaseRequest purchaseRequest) {
        this.purchaseRequest = purchaseRequest;
    }
    
    public Chemical getChemical() {
        return chemical;
    }
    
    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }
}