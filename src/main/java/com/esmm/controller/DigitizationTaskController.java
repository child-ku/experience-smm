package com.esmm.controller;

import com.esmm.model.DigitizationTask;
import com.esmm.service.AncientBookService;
import com.esmm.service.CollectionEquipmentService;
import com.esmm.service.DigitizationTaskService;
import com.esmm.service.UserService;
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
 * 数字化采集任务管理控制器
 */
@Controller
@RequestMapping("/digitizationTask")
public class DigitizationTaskController {

    @Autowired
    private DigitizationTaskService digitizationTaskService;

    @Autowired
    private AncientBookService ancientBookService;

    @Autowired
    private CollectionEquipmentService equipmentService;

    @Autowired
    private UserService userService;

    /**
     * 任务列表页面
     */
    @GetMapping("/list")
    @RequiresPermissions("task:view")
    public String list(Model model) {
        model.addAttribute("taskStatuses", DigitizationTask.TaskStatus.values());
        // 加载可用的设备和技术员
        model.addAttribute("equipmentList", equipmentService.findAvailableEquipment());
        model.addAttribute("technicians", userService.findByUserType(com.esmm.model.User.UserType.TECHNICIAN));
        return "digitizationTask/list";
    }

    /**
     * 获取任务列表数据
     */
    @GetMapping("/dataList")
    @RequiresPermissions("task:view")
    @ResponseBody
    public Map<String, Object> dataList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int limit,
            @RequestParam(required = false) String taskName,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) Long technicianId) {

        // 构建查询条件
        Map<String, Object> condition = new HashMap<>();
        if (taskName != null && !taskName.isEmpty()) {
            condition.put("taskName", taskName);
        }
        if (status != null && !status.isEmpty()) {
            condition.put("status", DigitizationTask.TaskStatus.valueOf(status));
        }
        if (technicianId != null) {
            condition.put("technicianId", technicianId);
        }

        // 分页查询
        Pageable pageable = PageRequest.of(page - 1, limit);
        Page<DigitizationTask> pageData = digitizationTaskService.findByCondition(condition, pageable);

        // 构建返回结果
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "");
        result.put("count", pageData.getTotalElements());
        result.put("data", pageData.getContent());

        return result;
    }

    /**
     * 新增任务页面
     */
    @GetMapping("/add")
    @RequiresPermissions("task:add")
    public String add(Model model) {
        model.addAttribute("taskStatuses", DigitizationTask.TaskStatus.values());
        // 加载所有待数字化的古籍
        model.addAttribute("ancientBooks", ancientBookService.findByDigitalStatus(com.esmm.model.AncientBook.DigitalStatus.PENDING));
        // 加载所有可用设备
        model.addAttribute("equipmentList", equipmentService.findAvailableEquipment());
        return "digitizationTask/add";
    }

    /**
     * 保存任务信息
     */
    @PostMapping("/save")
    @RequiresPermissions({"task:add", "task:edit"})
    @ResponseBody
    public Map<String, Object> save(DigitizationTask task) {
        Map<String, Object> result = new HashMap<>();
        try {
            digitizationTaskService.save(task);
            result.put("code", 0);
            result.put("msg", "保存成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "保存失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 编辑任务页面
     */
    @GetMapping("/edit/{id}")
    @RequiresPermissions("task:edit")
    public String edit(@PathVariable Long id, Model model) {
        DigitizationTask task = digitizationTaskService.findById(id);
        model.addAttribute("task", task);
        model.addAttribute("taskStatuses", DigitizationTask.TaskStatus.values());
        model.addAttribute("ancientBooks", ancientBookService.findByDigitalStatus(com.esmm.model.AncientBook.DigitalStatus.PENDING));
        model.addAttribute("equipmentList", equipmentService.findAll());
        model.addAttribute("technicians", userService.findByUserType(com.esmm.model.User.UserType.TECHNICIAN));
        return "digitizationTask/edit";
    }

    /**
     * 删除任务
     */
    @PostMapping("/delete")
    @RequiresPermissions("task:delete")
    @ResponseBody
    public Map<String, Object> delete(@RequestParam Long id) {
        Map<String, Object> result = new HashMap<>();
        try {
            digitizationTaskService.deleteById(id);
            result.put("code", 0);
            result.put("msg", "删除成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "删除失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 查看任务详情
     */
    @GetMapping("/detail/{id}")
    @RequiresPermissions("task:view")
    public String detail(@PathVariable Long id, Model model) {
        DigitizationTask task = digitizationTaskService.findById(id);
        model.addAttribute("task", task);
        return "digitizationTask/detail";
    }

    /**
     * 更新任务状态
     */
    @PostMapping("/updateStatus")
    @RequiresPermissions("task:edit")
    @ResponseBody
    public Map<String, Object> updateStatus(@RequestParam Long id, @RequestParam String status) {
        Map<String, Object> result = new HashMap<>();
        try {
            digitizationTaskService.updateStatus(id, DigitizationTask.TaskStatus.valueOf(status));
            result.put("code", 0);
            result.put("msg", "更新成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "更新失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 分配任务给技术员
     */
    @PostMapping("/assignTask")
    @RequiresPermissions("task:edit")
    @ResponseBody
    public Map<String, Object> assignTask(@RequestParam Long taskId, @RequestParam Long technicianId, @RequestParam String technicianName) {
        Map<String, Object> result = new HashMap<>();
        try {
            digitizationTaskService.assignTask(taskId, technicianId, technicianName);
            // 同时更新古籍的数字化状态为采集中
            DigitizationTask task = digitizationTaskService.findById(taskId);
            if (task != null && task.getAncientBook() != null) {
                ancientBookService.updateDigitalStatus(task.getAncientBook().getId(), com.esmm.model.AncientBook.DigitalStatus.COLLECTING);
            }
            result.put("code", 0);
            result.put("msg", "分配成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "分配失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 更新任务进度
     */
    @PostMapping("/updateProgress")
    @RequiresPermissions("task:edit")
    @ResponseBody
    public Map<String, Object> updateProgress(@RequestParam Long id, @RequestParam Integer progress) {
        Map<String, Object> result = new HashMap<>();
        try {
            digitizationTaskService.updateProgress(id, progress);
            // 如果进度达到100%，更新古籍的数字化状态为处理中
            if (progress >= 100) {
                DigitizationTask task = digitizationTaskService.findById(id);
                if (task != null && task.getAncientBook() != null) {
                    ancientBookService.updateDigitalStatus(task.getAncientBook().getId(), com.esmm.model.AncientBook.DigitalStatus.PROCESSING);
                }
            }
            result.put("code", 0);
            result.put("msg", "更新成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "更新失败：" + e.getMessage());
        }
        return result;
    }
}