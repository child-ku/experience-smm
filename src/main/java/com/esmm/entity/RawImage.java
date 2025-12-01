package com.esmm.entity;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;

@Data
@Entity
@Table(name = "raw_image")
public class RawImage {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "task_id", nullable = false)
    private CollectionTask collectionTask;

    @Column(name = "file_name", nullable = false, length = 200)
    private String fileName;

    @Column(name = "file_path", nullable = false, length = 500)
    private String filePath;

    @Column(name = "file_size")
    private Long fileSize;

    @Column(name = "upload_time", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date uploadTime = new Date();

    @Column(name = "backup_status", length = 20)
    private String backupStatus = "未备份";
}
