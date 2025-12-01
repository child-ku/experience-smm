package com.hazardous.chemical.controller;

import com.hazardous.chemical.entity.Supplier;
import com.hazardous.chemical.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/supplier")
public class SupplierController {

    @Autowired
    private SupplierService supplierService;

    @GetMapping("/list")
    public String list(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        List<Supplier> suppliers = supplierService.findAll();
        model.addAttribute("suppliers", suppliers);
        return "supplier/list";
    }

    @GetMapping("/add")
    public String add(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        model.addAttribute("supplier", new Supplier());
        return "supplier/add";
    }

    @PostMapping("/add")
    public String doAdd(@ModelAttribute Supplier supplier, Model model) {
        try {
            supplier.setStatus(true);
            supplierService.save(supplier);
            return "redirect:/supplier/list";
        } catch (Exception e) {
            model.addAttribute("error", "添加失败：" + e.getMessage());
            model.addAttribute("supplier", supplier);
            return "supplier/add";
        }
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        Supplier supplier = supplierService.findById(id);
        model.addAttribute("supplier", supplier);
        return "supplier/edit";
    }

    @PostMapping("/edit/{id}")
    public String doEdit(@PathVariable Long id, @ModelAttribute Supplier supplier, Model model) {
        try {
            supplier.setId(id);
            supplierService.save(supplier);
            return "redirect:/supplier/list";
        } catch (Exception e) {
            model.addAttribute("error", "修改失败：" + e.getMessage());
            model.addAttribute("supplier", supplier);
            return "supplier/edit";
        }
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        supplierService.deleteById(id);
        return "redirect:/supplier/list";
    }
}
