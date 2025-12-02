package com.buzzer.repository;

import com.buzzer.entity.Order;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;

@Repository
public interface OrderRepository extends JpaRepository<Order, Long> {

    /**
     * 根据订单编号查找订单
     * @param orderNo 订单编号
     * @return 订单对象
     */
    Order findByOrderNo(String orderNo);

    /**
     * 根据客户ID查找订单
     * @param customerId 客户ID
     * @return 订单列表
     */
    List<Order> findByCustomerId(Long customerId);

    /**
     * 根据订单状态查找订单
     * @param status 订单状态
     * @return 订单列表
     */
    List<Order> findByStatus(Integer status);

    /**
     * 根据客户ID和订单状态查找订单
     * @param customerId 客户ID
     * @param status 订单状态
     * @return 订单列表
     */
    List<Order> findByCustomerIdAndStatus(Long customerId, Integer status);

    /**
     * 根据创建时间范围查找订单
     * @param startDate 开始时间
     * @param endDate 结束时间
     * @return 订单列表
     */
    List<Order> findByCreateTimeBetween(Date startDate, Date endDate);

    /**
     * 查找指定客户的历史订单
     * @param customerId 客户ID
     * @return 订单列表（按创建时间倒序）
     */
    @Query("SELECT o FROM Order o WHERE o.customer.id = :customerId ORDER BY o.createTime DESC")
    List<Order> findHistoryOrdersByCustomerId(@Param("customerId") Long customerId);

    /**
     * 根据订单类型查找订单
     * @param orderType 订单类型
     * @return 订单列表
     */
    List<Order> findByOrderType(Integer orderType);

}