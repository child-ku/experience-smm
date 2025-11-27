package com.essm.entity;

import lombok.Data;

import java.util.Date;

@Data
public class AssetApply {
    private Integer id;
    private Integer assetId;
    private Integer applicantId;
    private String applyReason;
    private Date expectedUseTime;
    private Date applyTime;
    private Integer approverId;
    private Date approveTime;
    private String approveStatus;
    private String approveComment;
    private Integer issuerId;
    private Date issueTime;

    // 扩展字段
    private String assetName;
    private String applicantName;
    private String applicantDepartment;
    private String approverName;
    private String issuerName;
    private String approveStatusName;
}
