package com.essm.entity;

import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
public class AssetInfo {
    private Integer id;
    private String assetName;
    private Integer categoryId;
    private String specification;
    private Date purchaseDate;
    private BigDecimal price;
    private String supplier;
    private Integer departmentId;
    private String status;
    private String description;
    private Date createTime;

    // 扩展字段
    private String categoryName;
    private String departmentName;
    private String statusName;
}
