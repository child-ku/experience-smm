package com.buzzer.entity;

import lombok.Data;
import javax.persistence.*;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

@Data
@Entity
@Table(name = "orders")
public class Order implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "order_no", unique = true, nullable = false, length = 30)
    private String orderNo; // 订单编号

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "customer_id", nullable = false)
    private Customer customer; // 关联客户

    @Column(name = "order_type")
    private Integer orderType; // 订单类型：1-电话接单，2-自助下单

    @Column(name = "bottle_count")
    private Integer bottleCount; // 订购瓶数

    @Column(name = "return_bottle_count")
    private Integer returnBottleCount; // 退瓶数量

    @Column(name = "exchange_bottle_count")
    private Integer exchangeBottleCount; // 换瓶数量

    @Column(name = "total_amount", precision = 10, scale = 2)
    private BigDecimal totalAmount; // 订单总金额

    @Column(name = "status")
    private Integer status; // 订单状态：1-待配送，2-配送中，3-已完成

    @Column(name = "delivery_time")
    private Date deliveryTime; // 配送时间

    @Column(name = "complete_time")
    private Date completeTime; // 完成时间

    @Column(name = "remarks", length = 500)
    private String remarks; // 订单备注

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