package com.esmm.entity;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

/**
 * MSDS文件实体类
 */
@Entity
@Table(name = "msds_file")
public class MsdsFile implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "file_name", nullable = false, length = 200)
    private String fileName; // 文件名
    
    @Column(name = "file_path", nullable = false, length = 300)
    private String filePath; // 文件路径
    
    @Column(name = "file_size")
    private Long fileSize; // 文件大小（字节）
    
    @Column(name = "file_type", length = 50)
    private String fileType; // 文件类型
    
    @Column(name = "version", nullable = false, length = 50)
    private String version; // 版本号
    
    @Column(name = "description", length = 500)
    private String description; // 描述
    
    @Column(name = "upload_user", length = 50)
    private String uploadUser; // 上传人
    
    @Column(name = "upload_time")
    private Date uploadTime; // 上传时间
    
    @Column(name = "is_current")
    private Integer isCurrent = 0; // 是否为当前版本 1:是 0:否
    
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
    
    public String getFileName() {
        return fileName;
    }
    
    public void setFileName(String fileName) {
        this.fileName = fileName;
    }
    
    public String getFilePath() {
        return filePath;
    }
    
    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }
    
    public Long getFileSize() {
        return fileSize;
    }
    
    public void setFileSize(Long fileSize) {
        this.fileSize = fileSize;
    }
    
    public String getFileType() {
        return fileType;
    }
    
    public void setFileType(String fileType) {
        this.fileType = fileType;
    }
    
    public String getVersion() {
        return version;
    }
    
    public void setVersion(String version) {
        this.version = version;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getUploadUser() {
        return uploadUser;
    }
    
    public void setUploadUser(String uploadUser) {
        this.uploadUser = uploadUser;
    }
    
    public Date getUploadTime() {
        return uploadTime;
    }
    
    public void setUploadTime(Date uploadTime) {
        this.uploadTime = uploadTime;
    }
    
    public Integer getIsCurrent() {
        return isCurrent;
    }
    
    public void setIsCurrent(Integer isCurrent) {
        this.isCurrent = isCurrent;
    }
    
    public Chemical getChemical() {
        return chemical;
    }
    
    public void setChemical(Chemical chemical) {
        this.chemical = chemical;
    }
}