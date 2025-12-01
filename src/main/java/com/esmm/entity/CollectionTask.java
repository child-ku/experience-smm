package com.esmm.entity;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;

@Data
@Entity
@Table(name = "collection_task")
public class CollectionTask {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "plan_id", nullable = false)
    private CollectionPlan collectionPlan;

    @ManyToOne
    @JoinColumn(name = "device_id")
    private CollectionDevice collectionDevice;

    @ManyToOne
    @JoinColumn(name = "technician_id")
    private User technician;

    @Column(length = 20)
    private String status = "未开始";

    private Integer progress = 0;

    @Column(name = "start_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date startTime;

    @Column(name = "end_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date endTime;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(name = "create_time", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createTime = new Date();
}
