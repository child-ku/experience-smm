package com.essm.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.util.Date;

@Data
public class Asset {
    private Integer id;
    private String name;
    private Integer categoryId;
    private String specification;
    private Date purchaseDate;
    private BigDecimal price;
    private Integer supplierId;
    private Integer departmentId;
    private Integer userId;
    private String status;
    private String description;
    private Date createTime;
    
    // 关联信息
    private AssetCategory category;
    private Supplier supplier;
    private Department department;
    private User user;
}
