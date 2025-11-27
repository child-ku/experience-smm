package com.essm.controller;

import com.essm.entity.Asset;
import com.essm.entity.AssetCategory;
import com.essm.entity.Department;
import com.essm.entity.Supplier;
import com.essm.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/asset")
public class AssetController {

    @Autowired
    private AssetService assetService;

    @Autowired
    private AssetCategoryService categoryService;

    @Autowired
    private SupplierService supplierService;

    @Autowired
    private DepartmentService departmentService;

    @GetMapping("/list")
    public String list(@RequestParam(required = false) Integer categoryId,
                      @RequestParam(required = false) Integer departmentId,
                      @RequestParam(required = false) String status,
                      Model model) {
        Map<String, Object> condition = new HashMap<>();
        condition.put("categoryId", categoryId);
        condition.put("departmentId", departmentId);
        condition.put("status", status);
        
        List<Asset> assets = assetService.findByCondition(condition);
        List<AssetCategory> categories = categoryService.findAll();
        List<Department> departments = departmentService.findAll();
        
        model.addAttribute("assets", assets);
        model.addAttribute("categories", categories);
        model.addAttribute("departments", departments);
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("departmentId", departmentId);
        model.addAttribute("status", status);
        
        return "asset/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        List<AssetCategory> categories = categoryService.findAll();
        List<Supplier> suppliers = supplierService.findAll();
        List<Department> departments = departmentService.findAll();
        
        model.addAttribute("categories", categories);
        model.addAttribute("suppliers", suppliers);
        model.addAttribute("departments", departments);
        return "asset/add";
    }

    @PostMapping("/add")
    public String doAdd(Asset asset) {
        assetService.save(asset);
        return "redirect:/asset/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        Asset asset = assetService.findById(id);
        List<AssetCategory> categories = categoryService.findAll();
        List<Supplier> suppliers = supplierService.findAll();
        List<Department> departments = departmentService.findAll();
        
        model.addAttribute("asset", asset);
        model.addAttribute("categories", categories);
        model.addAttribute("suppliers", suppliers);
        model.addAttribute("departments", departments);
        return "asset/edit";
    }

    @PostMapping("/edit")
    public String doEdit(Asset asset) {
        assetService.update(asset);
        return "redirect:/asset/list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Integer id, Model model) {
        Asset asset = assetService.findById(id);
        model.addAttribute("asset", asset);
        return "asset/detail";
    }
}
