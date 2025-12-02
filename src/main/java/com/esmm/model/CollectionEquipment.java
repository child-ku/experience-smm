package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;
import java.util.List;

/**
 * 采集设备实体类
 */
@Data
@Entity
@Table(name = "collection_equipment")
public class CollectionEquipment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 设备名称 */
    private String name;

    /** 设备型号 */
    private String model;

    /** 设备类型 */
    @Enumerated(EnumType.STRING)
    private EquipmentType type;

    /** 设备状态 */
    @Enumerated(EnumType.STRING)
    private EquipmentStatus status;

    /** 设备位置 */
    private String location;

    /** 购买日期 */
    private Date purchaseDate;

    /** 最近维护日期 */
    private Date lastMaintenanceDate;

    /** 设备描述 */
    private String description;

    /** 使用说明 */
    @Lob
    private String usageInstruction;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /** 使用该设备的采集任务 */
    @OneToMany(mappedBy = "equipment", fetch = FetchType.LAZY)
    private List<DigitizationTask> digitizationTasks;

    /** 设备类型枚举 */
    public enum EquipmentType {
        SCANNER, CAMERA, OTHER
    }

    /** 设备状态枚举 */
    public enum EquipmentStatus {
        AVAILABLE, IN_USE, MAINTENANCE, FAULTY
    }
}