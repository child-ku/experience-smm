package com.hazardous.chemical.controller;

import com.hazardous.chemical.entity.Inventory;
import com.hazardous.chemical.service.InventoryService;
import com.hazardous.chemical.service.ChemicalService;
import com.hazardous.chemical.service.SupplierService;
import com.hazardous.chemical.service.PurchaseApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/inventory")
public class InventoryController {

    @Autowired
    private InventoryService inventoryService;

    @Autowired
    private ChemicalService chemicalService;

    @Autowired
    private SupplierService supplierService;

    @Autowired
    private PurchaseApplicationService purchaseApplicationService;

    @GetMapping("/list")
    public String list(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        List<Inventory> inventories = inventoryService.findAll();
        model.addAttribute("inventories", inventories);
        return "inventory/list";
    }

    @GetMapping("/add")
    public String add(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        model.addAttribute("inventory", new Inventory());
        model.addAttribute("chemicals", chemicalService.findAll());
        model.addAttribute("suppliers", supplierService.findAll());
        model.addAttribute("purchaseApplications", purchaseApplicationService.findAll());
        return "inventory/add";
    }

    @PostMapping("/add")
    public String doAdd(@ModelAttribute Inventory inventory, Model model, HttpSession session) {
        try {
            inventory.setCreateTime(new Date());
            inventory.setUpdateTime(new Date());
            inventoryService.save(inventory);
            return "redirect:/inventory/list";
        } catch (Exception e) {
            model.addAttribute("error", "添加失败：" + e.getMessage());
            model.addAttribute("inventory", inventory);
            model.addAttribute("chemicals", chemicalService.findAll());
            model.addAttribute("suppliers", supplierService.findAll());
            model.addAttribute("purchaseApplications", purchaseApplicationService.findAll());
            return "inventory/add";
        }
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        Inventory inventory = inventoryService.findById(id);
        model.addAttribute("inventory", inventory);
        model.addAttribute("chemicals", chemicalService.findAll());
        model.addAttribute("suppliers", supplierService.findAll());
        model.addAttribute("purchaseApplications", purchaseApplicationService.findAll());
        return "inventory/edit";
    }

    @PostMapping("/edit/{id}")
    public String doEdit(@PathVariable Long id, @ModelAttribute Inventory inventory, Model model) {
        try {
            inventory.setId(id);
            inventoryService.save(inventory);
            return "redirect:/inventory/list";
        } catch (Exception e) {
            model.addAttribute("error", "修改失败：" + e.getMessage());
            model.addAttribute("inventory", inventory);
            model.addAttribute("chemicals", chemicalService.findAll());
            model.addAttribute("suppliers", supplierService.findAll());
            model.addAttribute("purchaseApplications", purchaseApplicationService.findAll());
            return "inventory/edit";
        }
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        inventoryService.deleteById(id);
        return "redirect:/inventory/list";
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        Inventory inventory = inventoryService.findById(id);
        model.addAttribute("inventory", inventory);
        return "inventory/view";
    }
}
