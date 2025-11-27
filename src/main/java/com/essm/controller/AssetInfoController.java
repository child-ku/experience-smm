package com.essm.controller;

import com.essm.entity.AssetInfo;
import com.essm.entity.AssetCategory;
import com.essm.entity.User;
import com.essm.service.AssetInfoService;
import com.essm.service.AssetCategoryService;
import com.essm.service.UserService;
import org.apache.shiro.SecurityUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/asset")
public class AssetInfoController {

    @Autowired
    private AssetInfoService assetInfoService;

    @Autowired
    private AssetCategoryService assetCategoryService;

    @Autowired
    private UserService userService;

    @GetMapping("/list")
    public String list(@RequestParam(value = "assetName", required = false) String assetName,
                       @RequestParam(value = "categoryId", required = false) Integer categoryId,
                       @RequestParam(value = "status", required = false) String status,
                       @RequestParam(value = "departmentId", required = false) Integer departmentId,
                       Model model) {
        List<AssetInfo> assetList = assetInfoService.findByCondition(assetName, categoryId, status, departmentId);
        List<AssetCategory> categoryList = assetCategoryService.findAll();
        List<User> userList = userService.findAll();

        model.addAttribute("assetList", assetList);
        model.addAttribute("categoryList", categoryList);
        model.addAttribute("userList", userList);
        model.addAttribute("assetName", assetName);
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("status", status);
        model.addAttribute("departmentId", departmentId);

        return "asset/list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        List<AssetCategory> categoryList = assetCategoryService.findAll();
        List<User> userList = userService.findAll();
        model.addAttribute("categoryList", categoryList);
        model.addAttribute("userList", userList);
        return "asset/add";
    }

    @PostMapping("/add")
    public String doAdd(AssetInfo assetInfo) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        assetInfoService.save(assetInfo);
        return "redirect:/asset/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Integer id, Model model) {
        AssetInfo assetInfo = assetInfoService.findById(id);
        List<AssetCategory> categoryList = assetCategoryService.findAll();
        List<User> userList = userService.findAll();

        model.addAttribute("asset", assetInfo);
        model.addAttribute("categoryList", categoryList);
        model.addAttribute("userList", userList);
        return "asset/edit";
    }

    @PostMapping("/edit")
    public String doEdit(AssetInfo assetInfo) {
        assetInfoService.update(assetInfo);
        return "redirect:/asset/list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable("id") Integer id, Model model) {
        AssetInfo assetInfo = assetInfoService.findById(id);
        model.addAttribute("asset", assetInfo);
        return "asset/detail";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Integer id) {
        assetInfoService.delete(id);
        return "redirect:/asset/list";
    }
}
