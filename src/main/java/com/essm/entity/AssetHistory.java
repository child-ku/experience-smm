package com.essm.entity;

import lombok.Data;
import java.util.Date;

@Data
public class AssetHistory {
    private Integer id;
    private Integer assetId;
    private String operationType;
    private Integer operatorId;
    private Date operationDate;
    private String description;
    
    // 关联信息
    private User operator;
}