package com.essm.controller;

import com.essm.entity.UseApplication;
import com.essm.entity.Asset;
import com.essm.entity.User;
import com.essm.service.UseApplicationService;
import com.essm.service.AssetService;
import com.essm.service.UserService;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.subject.Subject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/application")
public class UseApplicationController {

    @Autowired
    private UseApplicationService applicationService;

    @Autowired
    private AssetService assetService;

    @Autowired
    private UserService userService;

    @GetMapping("/list")
    public String list(@RequestParam(required = false) String status, Model model) {
        Map<String, Object> condition = new HashMap<>();
        condition.put("status", status);
        
        List<UseApplication> applications = applicationService.findByCondition(condition);
        model.addAttribute("applications", applications);
        model.addAttribute("status", status);
        return "application/list";
    }

    @GetMapping("/apply")
    public String apply(Model model) {
        Map<String, Object> condition = new HashMap<>();
        condition.put("status", "available");
        List<Asset> availableAssets = assetService.findByCondition(condition);
        model.addAttribute("availableAssets", availableAssets);
        return "application/apply"; 
    }

    @PostMapping("/apply")
    public String doApply(UseApplication application) {
        Subject subject = SecurityUtils.getSubject();
        User user = (User) subject.getPrincipal();
        application.setApplicantId(user.getId());
        application.setStatus("pending");
        applicationService.save(application);
        return "redirect:/application/list";
    }

    @GetMapping("/approve/{id}")
    public String approve(@PathVariable Integer id, Model model) {
        UseApplication application = applicationService.findById(id);
        model.addAttribute("application", application);
        return "application/approve";
    }

    @PostMapping("/approve")
    public String doApprove(UseApplication application, String action) {
        Subject subject = SecurityUtils.getSubject();
        User user = (User) subject.getPrincipal();
        
        UseApplication existingApp = applicationService.findById(application.getId());
        existingApp.setApproverId(user.getId());
        existingApp.setApproveComment(application.getApproveComment());
        
        if ("approve".equals(action)) {
            existingApp.setStatus("approved");
        } else {
            existingApp.setStatus("rejected");
        }
        
        applicationService.update(existingApp);
        return "redirect:/application/list";
    }

    @GetMapping("/issue/{id}")
    public String issue(@PathVariable Integer id, Model model) {
        UseApplication application = applicationService.findById(id);
        model.addAttribute("application", application);
        return "application/issue";
    }

    @PostMapping("/issue")
    public String doIssue(UseApplication application) {
        Subject subject = SecurityUtils.getSubject();
        User user = (User) subject.getPrincipal();
        
        UseApplication existingApp = applicationService.findById(application.getId());
        existingApp.setIssuerId(user.getId());
        existingApp.setStatus("issued");
        applicationService.update(existingApp);
        
        // 更新资产状态为已领用
        Asset asset = assetService.findById(existingApp.getAssetId());
        asset.setStatus("used");
        asset.setUserId(existingApp.getApplicantId());
        assetService.update(asset);
        
        return "redirect:/application/list";
    }
}
