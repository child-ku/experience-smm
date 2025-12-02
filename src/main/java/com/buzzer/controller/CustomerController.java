package com.buzzer.controller;

import com.buzzer.entity.Customer;
import com.buzzer.service.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/customer")
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    /**
     * 跳转到客户列表页面
     */
    @GetMapping("/list")
    public String customerListPage(Model model, @RequestParam(required = false) String name,
                                    @RequestParam(required = false) String phone) {
        List<Customer> customerList;
        if (name != null && !name.isEmpty() || phone != null && !phone.isEmpty()) {
            // 根据姓名和手机号模糊查询
            customerList = customerService.findByNameAndPhone(name != null ? name : "", phone != null ? phone : "");
        } else {
            // 查询所有客户
            customerList = customerService.findAll();
        }
        model.addAttribute("customerList", customerList);
        model.addAttribute("name", name);
        model.addAttribute("phone", phone);
        return "customer/list";
    }

    /**
     * 跳转到添加客户页面
     */
    @GetMapping("/add")
    public String addCustomerPage(Model model) {
        model.addAttribute("customer", new Customer());
        return "customer/add";
    }

    /**
     * 处理添加客户请求
     */
    @PostMapping("/add")
    public String addCustomer(@ModelAttribute Customer customer, Model model) {
        try {
            // 检查手机号是否已存在
            Customer existingCustomer = customerService.findByPhone(customer.getPhone());
            if (existingCustomer != null) {
                model.addAttribute("error", "手机号已存在");
                model.addAttribute("customer", customer);
                return "customer/add";
            }

            // 设置默认状态为启用
            if (customer.getStatus() == null) {
                customer.setStatus(1);
            }

            // 保存客户
            customerService.save(customer);
            return "redirect:/customer/list";
        } catch (Exception e) {
            model.addAttribute("error", "添加客户失败: " + e.getMessage());
            model.addAttribute("customer", customer);
            return "customer/add";
        }
    }

    /**
     * 跳转到编辑客户页面
     */
    @GetMapping("/edit/{id}")
    public String editCustomerPage(@PathVariable Long id, Model model) {
        Customer customer = customerService.findById(id);
        if (customer == null) {
            return "redirect:/customer/list";
        }
        model.addAttribute("customer", customer);
        return "customer/edit";
    }

    /**
     * 处理编辑客户请求
     */
    @PostMapping("/edit")
    public String editCustomer(@ModelAttribute Customer customer, Model model) {
        try {
            // 检查手机号是否已被其他客户使用
            Customer existingCustomer = customerService.findByPhone(customer.getPhone());
            if (existingCustomer != null && !existingCustomer.getId().equals(customer.getId())) {
                model.addAttribute("error", "手机号已存在");
                model.addAttribute("customer", customer);
                return "customer/edit";
            }

            // 保存客户
            customerService.save(customer);
            return "redirect:/customer/list";
        } catch (Exception e) {
            model.addAttribute("error", "编辑客户失败: " + e.getMessage());
            model.addAttribute("customer", customer);
            return "customer/edit";
        }
    }

    /**
     * 处理删除客户请求
     */
    @GetMapping("/delete/{id}")
    public String deleteCustomer(@PathVariable Long id) {
        try {
            customerService.deleteById(id);
        } catch (Exception e) {
            // 处理删除失败的情况
        }
        return "redirect:/customer/list";
    }

    /**
     * 跳转到客户详情页面
     */
    @GetMapping("/detail/{id}")
    public String customerDetailPage(@PathVariable Long id, Model model) {
        Customer customer = customerService.findById(id);
        if (customer == null) {
            return "redirect:/customer/list";
        }
        model.addAttribute("customer", customer);
        return "customer/detail";
    }

}