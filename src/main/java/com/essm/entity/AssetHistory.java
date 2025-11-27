package com.essm.entity;

import lombok.Data;

import java.util.Date;

@Data
public class AssetHistory {
    private Integer id;
    private Integer assetId;
    private String operationType;
    private Integer operatorId;
    private Date operationTime;
    private String description;

    // 扩展字段
    private String assetName;
    private String operatorName;
    private String operatorDepartment;
}
