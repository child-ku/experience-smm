package com.essm.entity;

import lombok.Data;
import java.util.Date;

@Data
public class UseApplication {
    private Integer id;
    private Integer assetId;
    private Integer applicantId;
    private Date applyDate;
    private String reason;
    private Integer expectedUseTime;
    private String status;
    private Integer approverId;
    private Date approveDate;
    private String approveComment;
    private Integer issuerId;
    private Date issueDate;
    
    // 关联信息
    private Asset asset;
    private User applicant;
    private User approver;
    private User issuer;
}
