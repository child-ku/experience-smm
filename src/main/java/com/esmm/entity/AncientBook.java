package com.esmm.entity;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;

@Data
@Entity
@Table(name = "ancient_book")
public class AncientBook {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(length = 100)
    private String author;

    @Column(length = 50)
    private String version;

    @Column(length = 50)
    private String year;

    @Column(length = 100)
    private String format;

    @Column(length = 50)
    private String size;

    @Column(name = "preservation_status", length = 50)
    private String preservationStatus;

    @Column(name = "restoration_history", columnDefinition = "TEXT")
    private String restorationHistory;

    @Column(name = "cultural_level", length = 20)
    private String culturalLevel = "普通古籍";

    @Column(name = "digital_status", length = 20)
    private String digitalStatus = "待数字化";

    @Column(name = "create_time", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createTime = new Date();

    @Column(name = "update_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date updateTime = new Date();
}
