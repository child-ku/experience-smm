package com.esmm.controller;

import com.esmm.model.AncientBook;
import com.esmm.service.AncientBookService;
import org.apache.shiro.authz.annotation.RequiresPermissions;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.util.HashMap;
import java.util.Map;

/**
 * 古籍档案管理控制器
 */
@Controller
@RequestMapping("/ancientBook")
public class AncientBookController {

    @Autowired
    private AncientBookService ancientBookService;

    /**
     * 古籍列表页面
     */
    @GetMapping("/list")
    @RequiresPermissions("book:view")
    public String list(Model model) {
        // 加载所有文物级别和数字化状态枚举值
        model.addAttribute("relicLevels", AncientBook.RelicLevel.values());
        model.addAttribute("digitalStatuses", AncientBook.DigitalStatus.values());
        return "ancientBook/list";
    }

    /**
     * 获取古籍列表数据
     */
    @GetMapping("/dataList")
    @RequiresPermissions("book:view")
    @ResponseBody
    public Map<String, Object> dataList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int limit,
            @RequestParam(required = false) String title,
            @RequestParam(required = false) String author,
            @RequestParam(required = false) String relicLevel,
            @RequestParam(required = false) String digitalStatus) {

        // 构建查询条件
        Map<String, Object> condition = new HashMap<>();
        if (title != null && !title.isEmpty()) {
            condition.put("title", title);
        }
        if (author != null && !author.isEmpty()) {
            condition.put("author", author);
        }
        if (relicLevel != null && !relicLevel.isEmpty()) {
            condition.put("relicLevel", AncientBook.RelicLevel.valueOf(relicLevel));
        }
        if (digitalStatus != null && !digitalStatus.isEmpty()) {
            condition.put("digitalStatus", AncientBook.DigitalStatus.valueOf(digitalStatus));
        }

        // 分页查询
        Pageable pageable = PageRequest.of(page - 1, limit);
        Page<AncientBook> pageData = ancientBookService.findByCondition(condition, pageable);

        // 构建返回结果
        Map<String, Object> result = new HashMap<>();
        result.put("code", 0);
        result.put("msg", "");
        result.put("count", pageData.getTotalElements());
        result.put("data", pageData.getContent());

        return result;
    }

    /**
     * 新增古籍页面
     */
    @GetMapping("/add")
    @RequiresPermissions("book:add")
    public String add(Model model) {
        model.addAttribute("relicLevels", AncientBook.RelicLevel.values());
        model.addAttribute("digitalStatuses", AncientBook.DigitalStatus.values());
        return "ancientBook/add";
    }

    /**
     * 保存古籍信息
     */
    @PostMapping("/save")
    @RequiresPermissions({"book:add", "book:edit"})
    @ResponseBody
    public Map<String, Object> save(AncientBook ancientBook) {
        Map<String, Object> result = new HashMap<>();
        try {
            ancientBookService.save(ancientBook);
            result.put("code", 0);
            result.put("msg", "保存成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "保存失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 编辑古籍页面
     */
    @GetMapping("/edit/{id}")
    @RequiresPermissions("book:edit")
    public String edit(@PathVariable Long id, Model model) {
        AncientBook ancientBook = ancientBookService.findById(id);
        model.addAttribute("ancientBook", ancientBook);
        model.addAttribute("relicLevels", AncientBook.RelicLevel.values());
        model.addAttribute("digitalStatuses", AncientBook.DigitalStatus.values());
        return "ancientBook/edit";
    }

    /**
     * 删除古籍
     */
    @PostMapping("/delete")
    @RequiresPermissions("book:delete")
    @ResponseBody
    public Map<String, Object> delete(@RequestParam Long id) {
        Map<String, Object> result = new HashMap<>();
        try {
            ancientBookService.deleteById(id);
            result.put("code", 0);
            result.put("msg", "删除成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "删除失败：" + e.getMessage());
        }
        return result;
    }

    /**
     * 查看古籍详情
     */
    @GetMapping("/detail/{id}")
    @RequiresPermissions("book:view")
    public String detail(@PathVariable Long id, Model model) {
        AncientBook ancientBook = ancientBookService.findById(id);
        model.addAttribute("ancientBook", ancientBook);
        return "ancientBook/detail";
    }

    /**
     * 更新数字化状态
     */
    @PostMapping("/updateDigitalStatus")
    @RequiresPermissions("book:edit")
    @ResponseBody
    public Map<String, Object> updateDigitalStatus(@RequestParam Long id, @RequestParam String status) {
        Map<String, Object> result = new HashMap<>();
        try {
            ancientBookService.updateDigitalStatus(id, AncientBook.DigitalStatus.valueOf(status));
            result.put("code", 0);
            result.put("msg", "更新成功");
        } catch (Exception e) {
            result.put("code", 1);
            result.put("msg", "更新失败：" + e.getMessage());
        }
        return result;
    }
}