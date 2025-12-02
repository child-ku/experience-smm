package com.esmm.controller;

import com.esmm.model.CollectionEquipment;
import com.esmm.service.CollectionEquipmentService;
import org.apache.shiro.authz.annotation.RequiresPermissions;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 采集设备管理控制器
 */
@Controller
@RequestMapping("/equipment")
public class CollectionEquipmentController {

    @Autowired
    private CollectionEquipmentService equipmentService;

    /**
     * 设备列表页面
     */
    @GetMapping("/list")
    @RequiresPermissions("equipment:view")
    public String list(Model model) {
        model.addAttribute("equipmentTypes", CollectionEquipment.EquipmentType.values());
        model.addAttribute("equipmentStatuses", CollectionEquipment.EquipmentStatus.values());
        return "equipment/list";
    }

    /**
     * 获取设备列表数据
     */
    @GetMapping("/dataList")
    @RequiresPermissions("equipment:view")
    @ResponseBody
    public Map<String, Object> dataList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int limit,
            @RequestParam(required = false) String name,
            @RequestParam(required = false) String type,
            @RequestParam(required = false) String status) {

        // 构建查询条件
        Map<String, Object> condition = new HashMap<>();
        if (name != null && !name.isEmpty()) {
            condition.put("name", name);
        }
        if (type != null && !type.isEmpty()) {
            condition.put("type", CollectionEquipment.EquipmentType.valueOf(type));
        }
        if (status != null && !status.isEmpty()) {
            condition.put("status", CollectionEquipment.EquipmentStatus.valueOf(status));
        }

        // 分页查询
        Pageable pageable = PageRequest.of(page - 1, limit);
        Page<CollectionEquipment> pageData = equipmentService.findByCondition(condition, pageable);

        // 构建返回结果
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "");
        result.put("count", pageData.getTotalElements());
        result.put("data", pageData.getContent());

        return result;
    }

    /**
     * 新增设备页面
     */
    @GetMapping("/add")
    @RequiresPermissions("equipment:add")
    public String add(Model model) {
        model.addAttribute("equipmentTypes", CollectionEquipment.EquipmentType.values());
        model.addAttribute("equipmentStatuses", CollectionEquipment.EquipmentStatus.values());
        return "equipment/add";
    }

    /**
     * 保存设备信息
     */
    @PostMapping("/save")
    @RequiresPermissions({"equipment:add", "equipment:edit"})
    @ResponseBody
    public Map<String, Object> save(CollectionEquipment equipment) {
        Map<String, Object> result = new HashMap<>();
        try {
            equipmentService.save(equipment);
            result.put("code", 0);
            result.put("msg", "保存成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "保存失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 编辑设备页面
     */
    @GetMapping("/edit/{id}")
    @RequiresPermissions("equipment:edit")
    public String edit(@PathVariable Long id, Model model) {
        CollectionEquipment equipment = equipmentService.findById(id);
        model.addAttribute("equipment", equipment);
        model.addAttribute("equipmentTypes", CollectionEquipment.EquipmentType.values());
        model.addAttribute("equipmentStatuses", CollectionEquipment.EquipmentStatus.values());
        return "equipment/edit";
    }

    /**
     * 删除设备
     */
    @PostMapping("/delete")
    @RequiresPermissions("equipment:delete")
    @ResponseBody
    public Map<String, Object> delete(@RequestParam Long id) {
        Map<String, Object> result = new HashMap<>();
        try {
            equipmentService.deleteById(id);
            result.put("code", 0);
            result.put("msg", "删除成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "删除失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 查看设备详情
     */
    @GetMapping("/detail/{id}")
    @RequiresPermissions("equipment:view")
    public String detail(@PathVariable Long id, Model model) {
        CollectionEquipment equipment = equipmentService.findById(id);
        model.addAttribute("equipment", equipment);
        return "equipment/detail";
    }

    /**
     * 更新设备状态
     */
    @PostMapping("/updateStatus")
    @RequiresPermissions("equipment:edit")
    @ResponseBody
    public Map<String, Object> updateStatus(@RequestParam Long id, @RequestParam String status) {
        Map<String, Object> result = new HashMap<>();
        try {
            equipmentService.updateStatus(id, CollectionEquipment.EquipmentStatus.valueOf(status));
            result.put("code", 0);
            result.put("msg", "更新成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "更新失败：" + e.getMessage());
        }
        return result;
    }
}