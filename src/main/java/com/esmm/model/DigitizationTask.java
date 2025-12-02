package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;
import java.util.List;

/**
 * 数字化采集任务实体类
 */
@Data
@Entity
@Table(name = "digitization_task")
public class DigitizationTask {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 任务名称 */
    private String taskName;

    /** 任务描述 */
    private String description;

    /** 采集分辨率 */
    private String resolution;

    /** 色彩模式 */
    private String colorMode;

    /** 光源要求 */
    private String lightSource;

    /** 开始时间 */
    private Date startTime;

    /** 结束时间 */
    private Date endTime;

    /** 任务状态 */
    @Enumerated(EnumType.STRING)
    private TaskStatus status;

    /** 分配技术员ID */
    private Long technicianId;

    /** 分配技术员姓名 */
    private String technicianName;

    /** 进度百分比 */
    private Integer progress;

    /** 备注 */
    private String remark;

    /** 关联的古籍 */
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ancient_book_id")
    private AncientBook ancientBook;

    /** 采集的原始图像 */
    @OneToMany(mappedBy = "digitizationTask", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<RawImage> rawImages;

    /** 使用的采集设备 */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "equipment_id")
    private CollectionEquipment equipment;

    /** 任务状态枚举 */
    public enum TaskStatus {
        PENDING, IN_PROGRESS, COMPLETED, PAUSED, CANCELLED
    }
}