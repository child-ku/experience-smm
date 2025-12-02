package com.buzzer.entity;

import lombok.Data;
import javax.persistence.*;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

@Data
@Entity
@Table(name = "customer")
public class Customer implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "name", nullable = false, length = 50)
    private String name;

    @Column(name = "phone", unique = true, nullable = false, length = 20)
    private String phone;

    @Column(name = "address", nullable = false, length = 200)
    private String address;

    @Column(name = "floor", length = 10)
    private String floor; // 楼层信息

    @Column(name = "preferred_brand", length = 50)
    private String preferredBrand; // 偏好品牌

    @Column(name = "credit_limit", precision = 10, scale = 2)
    private BigDecimal creditLimit; // 信用额度

    @Column(name = "special_requirements", length = 500)
    private String specialRequirements; // 特殊要求

    @Column(name = "status")
    private Integer status; // 0: 禁用, 1: 启用

    @Column(name = "create_time")
    private Date createTime;

    @Column(name = "update_time")
    private Date updateTime;

    @PrePersist
    protected void onCreate() {
        createTime = new Date();
        updateTime = new Date();
    }

    @PreUpdate
    protected void onUpdate() {
        updateTime = new Date();
    }

}