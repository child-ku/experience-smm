package com.bottledwater.controller;

import com.bottledwater.entity.Order;
import com.bottledwater.entity.Customer;
import com.bottledwater.service.OrderService;
import com.bottledwater.service.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/order")
public class OrderController {
    @Autowired
    private OrderService orderService;

    @Autowired
    private CustomerService customerService;

    @GetMapping("/list")
    public String list(Model model) {
        List<Order> orders = orderService.findAll();
        model.addAttribute("orders", orders);
        return "order/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        List<Customer> customers = customerService.findAll();
        model.addAttribute("customers", customers);
        return "order/add";
    }

    @PostMapping("/add")
    public String doAdd(Order order) {
        // 生成订单号
        String orderNumber = "ORD" + System.currentTimeMillis();
        order.setOrderNumber(orderNumber);

        // 计算总金额
        if (order.getPrice() != null && order.getQuantity() != null) {
            order.setTotalAmount(order.getPrice().multiply(new BigDecimal(order.getQuantity())));
        }

        orderService.save(order);
        return "redirect:/order/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        Order order = orderService.findById(id);
        List<Customer> customers = customerService.findAll();
        model.addAttribute("order", order);
        model.addAttribute("customers", customers);
        return "order/edit";
    }

    @PostMapping("/edit")
    public String doEdit(Order order) {
        // 计算总金额
        if (order.getPrice() != null && order.getQuantity() != null) {
            order.setTotalAmount(order.getPrice().multiply(new BigDecimal(order.getQuantity())));
        }
        orderService.save(order);
        return "redirect:/order/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        orderService.deleteById(id);
        return "redirect:/order/list";
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        Order order = orderService.findById(id);
        model.addAttribute("order", order);
        return "order/view";
    }

    @GetMapping("/status/{status}")
    public String byStatus(@PathVariable String status, Model model) {
        List<Order> orders = orderService.findByStatus(status);
        model.addAttribute("orders", orders);
        model.addAttribute("currentStatus", status);
        return "order/list";
    }
}
