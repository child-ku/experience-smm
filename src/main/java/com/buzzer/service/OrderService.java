package com.buzzer.service;

import com.buzzer.entity.Order;
import java.util.Date;
import java.util.List;

public interface OrderService {

    /**
     * 根据ID查找订单
     * @param id 订单ID
     * @return 订单对象
     */
    Order findById(Long id);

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
    List<Order> findHistoryOrdersByCustomerId(Long customerId);

    /**
     * 根据订单类型查找订单
     * @param orderType 订单类型
     * @return 订单列表
     */
    List<Order> findByOrderType(Integer orderType);

    /**
     * 保存订单
     * @param order 订单对象
     * @return 保存后的订单对象
     */
    Order save(Order order);

    /**
     * 删除订单
     * @param id 订单ID
     */
    void deleteById(Long id);

    /**
     * 查询所有订单
     * @return 订单列表
     */
    List<Order> findAll();

    /**
     * 更新订单状态
     * @param id 订单ID
     * @param status 新的订单状态
     * @return 更新后的订单对象
     */
    Order updateOrderStatus(Long id, Integer status);

    /**
     * 生成订单编号
     * @return 唯一的订单编号
     */
    String generateOrderNo();

}