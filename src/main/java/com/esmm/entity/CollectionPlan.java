package com.esmm.entity;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;

@Data
@Entity
@Table(name = "collection_plan")
public class CollectionPlan {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)
    private AncientBook ancientBook;

    @Column(length = 20)
    private String resolution;

    @Column(name = "color_mode", length = 20)
    private String colorMode;

    @Column(name = "light_requirement", columnDefinition = "TEXT")
    private String lightRequirement;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(name = "create_time", updatable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date createTime = new Date();
}
