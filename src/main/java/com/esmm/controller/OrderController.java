package com.esmm.controller;

import com.esmm.entity.Customer;
import com.esmm.entity.Order;
import com.esmm.repository.CustomerRepository;
import com.esmm.repository.OrderRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @GetMapping("/list")
    public String list(Model model) {
        List<Order> orders = orderRepository.findAll();
        model.addAttribute("orders", orders);
        return "order/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        List<Customer> customers = customerRepository.findAll();
        model.addAttribute("order", new Order());
        model.addAttribute("customers", customers);
        model.addAttribute("statuses", Order.OrderStatus.values());
        return "order/add";
    }

    @PostMapping("/add")
    public String doAdd(Order order) {
        order.setCreateTime(new Date());
        order.setUpdateTime(new Date());
        orderRepository.save(order);
        return "redirect:/order/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, Model model) {
        Order order = orderRepository.findById(id).orElse(null);
        List<Customer> customers = customerRepository.findAll();
        model.addAttribute("order", order);
        model.addAttribute("customers", customers);
        model.addAttribute("statuses", Order.OrderStatus.values());
        return "order/edit";
    }

    @PostMapping("/edit")
    public String doEdit(Order order) {
        order.setUpdateTime(new Date());
        orderRepository.save(order);
        return "redirect:/order/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id) {
        orderRepository.deleteById(id);
        return "redirect:/order/list";
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable("id") Long id, Model model) {
        Order order = orderRepository.findById(id).orElse(null);
        model.addAttribute("order", order);
        return "order/view";
    }

    @GetMapping("/updateStatus/{id}/{status}")
    public String updateStatus(@PathVariable("id") Long id, @PathVariable("status") Order.OrderStatus status) {
        Order order = orderRepository.findById(id).orElse(null);
        if (order != null) {
            order.setStatus(status);
            order.setUpdateTime(new Date());
            orderRepository.save(order);
        }
        return "redirect:/order/list";
    }
}
