package com.buzzer.service.impl;

import com.buzzer.entity.Order;
import com.buzzer.repository.OrderRepository;
import com.buzzer.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;
import java.util.Random;

@Service
@Transactional
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderRepository orderRepository;

    @Override
    public Order findById(Long id) {
        return orderRepository.findById(id).orElse(null);
    }

    @Override
    public Order findByOrderNo(String orderNo) {
        return orderRepository.findByOrderNo(orderNo);
    }

    @Override
    public List<Order> findByCustomerId(Long customerId) {
        return orderRepository.findByCustomerId(customerId);
    }

    @Override
    public List<Order> findByStatus(Integer status) {
        return orderRepository.findByStatus(status);
    }

    @Override
    public List<Order> findByCustomerIdAndStatus(Long customerId, Integer status) {
        return orderRepository.findByCustomerIdAndStatus(customerId, status);
    }

    @Override
    public List<Order> findByCreateTimeBetween(Date startDate, Date endDate) {
        return orderRepository.findByCreateTimeBetween(startDate, endDate);
    }

    @Override
    public List<Order> findHistoryOrdersByCustomerId(Long customerId) {
        return orderRepository.findHistoryOrdersByCustomerId(customerId);
    }

    @Override
    public List<Order> findByOrderType(Integer orderType) {
        return orderRepository.findByOrderType(orderType);
    }

    @Override
    public Order save(Order order) {
        // 如果是新订单且没有订单编号，则生成订单编号
        if (order.getId() == null && order.getOrderNo() == null) {
            order.setOrderNo(generateOrderNo());
        }
        return orderRepository.save(order);
    }

    @Override
    public void deleteById(Long id) {
        orderRepository.deleteById(id);
    }

    @Override
    public List<Order> findAll() {
        return orderRepository.findAll();
    }

    @Override
    public Order updateOrderStatus(Long id, Integer status) {
        Order order = orderRepository.findById(id).orElse(null);
        if (order != null) {
            order.setStatus(status);
            // 根据状态更新相应的时间字段
            if (status == 2) { // 配送中
                order.setDeliveryTime(new Date());
            } else if (status == 3) { // 已完成
                order.setCompleteTime(new Date());
            }
            orderRepository.save(order);
        }
        return order;
    }

    @Override
    public String generateOrderNo() {
        // 生成订单编号：W + 年份后两位 + 月份 + 日期 + 四位随机数
        Date now = new Date();
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyMMdd");
        String datePart = sdf.format(now);
        String randomPart = String.format("%04d", new Random().nextInt(10000));
        return "W" + datePart + randomPart;
    }

}