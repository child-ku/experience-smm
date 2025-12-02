package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;

/**
 * 原始图像实体类
 */
@Data
@Entity
@Table(name = "raw_image")
public class RawImage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 图像文件名 */
    private String fileName;

    /** 图像路径 */
    private String filePath;

    /** 图像格式 */
    private String format;

    /** 图像大小（字节） */
    private Long fileSize;

    /** 图像分辨率 */
    private String resolution;

    /** 图像宽度 */
    private Integer width;

    /** 图像高度 */
    private Integer height;

    /** 拍摄/扫描时间 */
    private Date captureTime;

    /** 存储状态 */
    @Enumerated(EnumType.STRING)
    private StorageStatus storageStatus;

    /** 备份次数 */
    private Integer backupCount;

    /** 最后备份时间 */
    private Date lastBackupTime;

    /** 图像描述 */
    private String description;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /** 关联的采集任务 */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "task_id")
    private DigitizationTask digitizationTask;

    /** 存储状态枚举 */
    public enum StorageStatus {
        ORIGINAL, BACKED_UP, VERIFIED, ARCHIVED
    }
}