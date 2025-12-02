package com.buzzer.controller;

import com.buzzer.entity.Customer;
import com.buzzer.entity.Order;
import com.buzzer.service.CustomerService;
import com.buzzer.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private CustomerService customerService;

    /**
     * 跳转到订单列表页面
     */
    @GetMapping("/list")
    public String orderListPage(Model model, @RequestParam(required = false) String orderNo,
                                 @RequestParam(required = false) Integer status,
                                 @RequestParam(required = false) String customerName) {
        List<Order> orderList;
        if (orderNo != null && !orderNo.isEmpty()) {
            // 根据订单编号查询
            Order order = orderService.findByOrderNo(orderNo);
            orderList = (order != null) ? Arrays.asList(order) : Collections.emptyList();
        } else if (status != null) {
            // 根据订单状态查询
            orderList = orderService.findByStatus(status);
        } else if (customerName != null && !customerName.isEmpty()) {
            // 根据客户姓名模糊查询
            List<Customer> customerList = customerService.findByNameContaining(customerName);
            orderList = customerList.stream()
                    .flatMap(customer -> orderService.findByCustomerId(customer.getId()).stream())
                    .collect(Collectors.toList());
        } else {
            // 查询所有订单
            orderList = orderService.findAll();
        }
        model.addAttribute("orderList", orderList);
        model.addAttribute("orderNo", orderNo);
        model.addAttribute("status", status);
        model.addAttribute("customerName", customerName);
        return "order/list";
    }

    /**
     * 跳转到添加订单页面（电话接单）
     */
    @GetMapping("/add")
    public String addOrderPage(Model model) {
        model.addAttribute("order", new Order());
        model.addAttribute("customerList", customerService.findByStatus(1)); // 只显示启用状态的客户
        return "order/add";
    }

    /**
     * 处理添加订单请求（电话接单）
     */
    @PostMapping("/add")
    public String addOrder(@ModelAttribute Order order, Model model) {
        try {
            // 设置订单类型为电话接单
            order.setOrderType(1);
            // 设置默认状态为待配送
            if (order.getStatus() == null) {
                order.setStatus(1);
            }
            // 保存订单
            orderService.save(order);
            return "redirect:/order/list";
        } catch (Exception e) {
            model.addAttribute("error", "添加订单失败: " + e.getMessage());
            model.addAttribute("order", order);
            model.addAttribute("customerList", customerService.findByStatus(1));
            return "order/add";
        }
    }

    /**
     * 跳转到自助下单页面
     */
    @GetMapping("/self-order")
    public String selfOrderPage(Model model) {
        model.addAttribute("order", new Order());
        return "order/self-order";
    }

    /**
     * 处理自助下单请求
     */
    @PostMapping("/self-order")
    public String selfOrder(@ModelAttribute Order order, @RequestParam String customerPhone, Model model) {
        try {
            // 根据手机号查找客户
            Customer customer = customerService.findByPhone(customerPhone);
            if (customer == null) {
                model.addAttribute("error", "客户不存在，请先注册");
                model.addAttribute("order", order);
                model.addAttribute("customerPhone", customerPhone);
                return "order/self-order";
            }

            // 设置订单相关信息
            order.setCustomer(customer);
            order.setOrderType(2); // 自助下单
            order.setStatus(1); // 待配送

            // 保存订单
            orderService.save(order);
            model.addAttribute("success", "下单成功！订单编号：" + order.getOrderNo());
            model.addAttribute("order", new Order());
            return "order/self-order";
        } catch (Exception e) {
            model.addAttribute("error", "下单失败: " + e.getMessage());
            model.addAttribute("order", order);
            model.addAttribute("customerPhone", customerPhone);
            return "order/self-order";
        }
    }

    /**
     * 跳转到订单详情页面
     */
    @GetMapping("/detail/{id}")
    public String orderDetailPage(@PathVariable Long id, Model model) {
        Order order = orderService.findById(id);
        if (order == null) {
            return "redirect:/order/list";
        }
        model.addAttribute("order", order);
        return "order/detail";
    }

    /**
     * 跳转到编辑订单页面
     */
    @GetMapping("/edit/{id}")
    public String editOrderPage(@PathVariable Long id, Model model) {
        Order order = orderService.findById(id);
        if (order == null) {
            return "redirect:/order/list";
        }
        model.addAttribute("order", order);
        model.addAttribute("customerList", customerService.findByStatus(1));
        return "order/edit";
    }

    /**
     * 处理编辑订单请求
     */
    @PostMapping("/edit")
    public String editOrder(@ModelAttribute Order order, Model model) {
        try {
            // 保存订单
            orderService.save(order);
            return "redirect:/order/list";
        } catch (Exception e) {
            model.addAttribute("error", "编辑订单失败: " + e.getMessage());
            model.addAttribute("order", order);
            model.addAttribute("customerList", customerService.findByStatus(1));
            return "order/edit";
        }
    }

    /**
     * 处理更新订单状态请求
     */
    @GetMapping("/update-status/{id}/{status}")
    public String updateOrderStatus(@PathVariable Long id, @PathVariable Integer status) {
        try {
            orderService.updateOrderStatus(id, status);
        } catch (Exception e) {
            // 处理更新失败的情况
        }
        return "redirect:/order/list";
    }

    /**
     * 处理删除订单请求
     */
    @GetMapping("/delete/{id}")
    public String deleteOrder(@PathVariable Long id) {
        try {
            orderService.deleteById(id);
        } catch (Exception e) {
            // 处理删除失败的情况
        }
        return "redirect:/order/list";
    }

    /**
     * 跳转到客户历史订单页面
     */
    @GetMapping("/history/{customerId}")
    public String customerHistoryOrdersPage(@PathVariable Long customerId, Model model) {
        Customer customer = customerService.findById(customerId);
        if (customer == null) {
            return "redirect:/customer/list";
        }
        List<Order> historyOrders = orderService.findHistoryOrdersByCustomerId(customerId);
        model.addAttribute("customer", customer);
        model.addAttribute("historyOrders", historyOrders);
        return "order/history";
    }

}