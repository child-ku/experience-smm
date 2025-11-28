package com.esmm.crm.controller;

import com.esmm.crm.entity.Customer;
import com.esmm.crm.entity.DictCustomerType;
import com.esmm.crm.entity.DictIndustry;
import com.esmm.crm.service.CustomerService;
import com.esmm.crm.service.DictService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/customer")
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    @Autowired
    private DictService dictService;

    @GetMapping("/list")
    public String list(@RequestParam(required = false) String customerName,
                      @RequestParam(required = false) String level,
                      @RequestParam(required = false) String industry,
                      @RequestParam(required = false) String province,
                      Model model) {
        List<Customer> customers;
        if (customerName != null && !customerName.isEmpty()) {
            customers = customerService.findByCustomerNameContaining(customerName);
        } else if (level != null && !level.isEmpty()) {
            customers = customerService.findByLevel(level);
        } else if (industry != null && !industry.isEmpty()) {
            customers = customerService.findByIndustry(industry);
        } else if (province != null && !province.isEmpty()) {
            customers = customerService.findByProvince(province);
        } else {
            customers = customerService.findAll();
        }

        model.addAttribute("customers", customers);
        model.addAttribute("customerName", customerName);
        model.addAttribute("level", level);
        model.addAttribute("industry", industry);
        model.addAttribute("province", province);

        return "customer/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        prepareDictData(model);
        model.addAttribute("customer", new Customer());
        return "customer/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        Customer customer = customerService.findById(id);
        if (customer == null) {
            return "redirect:/customer/list";
        }
        prepareDictData(model);
        model.addAttribute("customer", customer);
        return "customer/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute Customer customer, RedirectAttributes redirectAttributes) {
        // Check for potential duplicates before saving
        List<Customer> duplicates = customerService.findPotentialDuplicates(
                customer.getCustomerName(),
                customer.getContactPhone(),
                customer.getEmail()
        );

        if (customer.getId() != null) {
            // For edit, exclude current customer from duplicates
            duplicates.removeIf(c -> c.getId().equals(customer.getId()));
        }

        if (!duplicates.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "发现潜在重复客户，请检查客户信息");
            return "redirect:/customer/add";
        }

        try {
            customerService.save(customer);
            redirectAttributes.addFlashAttribute("success", "客户保存成功");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "客户保存失败：" + e.getMessage());
        }

        return "redirect:/customer/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            customerService.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "客户删除成功");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "客户删除失败：" + e.getMessage());
        }
        return "redirect:/customer/list";
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        Customer customer = customerService.findById(id);
        if (customer == null) {
            return "redirect:/customer/list";
        }
        model.addAttribute("customer", customer);
        return "customer/view";
    }

    private void prepareDictData(Model model) {
        List<DictCustomerType> customerTypes = dictService.getActiveCustomerTypes();
        List<DictIndustry> industries = dictService.getActiveIndustries();
        model.addAttribute("customerTypes", customerTypes);
        model.addAttribute("industries", industries);
    }
}
