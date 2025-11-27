package com.contract.entity;

import java.util.Date;

public class ContractAttachment {
    private Integer id;
    private Integer contractId;
    private String fileName;
    private String filePath;
    private Long fileSize;
    private Date uploadTime;
    private Integer uploadUserId;
    private User uploadUser;

    // getter and setter methods
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public Integer getContractId() { return contractId; }
    public void setContractId(Integer contractId) { this.contractId = contractId; }
    public String getFileName() { return fileName; }
    public void setFileName(String fileName) { this.fileName = fileName; }
    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }
    public Long getFileSize() { return fileSize; }
    public void setFileSize(Long fileSize) { this.fileSize = fileSize; }
    public Date getUploadTime() { return uploadTime; }
    public void setUploadTime(Date uploadTime) { this.uploadTime = uploadTime; }
    public Integer getUploadUserId() { return uploadUserId; }
    public void setUploadUserId(Integer uploadUserId) { this.uploadUserId = uploadUserId; }
    public User getUploadUser() { return uploadUser; }
    public void setUploadUser(User uploadUser) { this.uploadUser = uploadUser; }
}