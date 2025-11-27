package com.essm.controller;

import com.essm.entity.AssetApply;
import com.essm.entity.AssetInfo;
import com.essm.entity.User;
import com.essm.service.AssetApplyService;
import com.essm.service.AssetInfoService;
import com.essm.service.UserService;
import org.apache.shiro.SecurityUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/apply")
public class AssetApplyController {

    @Autowired
    private AssetApplyService assetApplyService;

    @Autowired
    private AssetInfoService assetInfoService;

    @Autowired
    private UserService userService;

    @GetMapping("/apply")
    public String apply(Model model) {
        List<AssetInfo> assetList = assetInfoService.findByCondition(null, null, "available", null);
        model.addAttribute("assetList", assetList);
        return "apply/apply";
    }

    @PostMapping("/apply")
    public String doApply(AssetApply assetApply) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        assetApply.setApplicantId(currentUser.getId());
        assetApply.setApplyTime(new Date());
        assetApply.setApproveStatus("pending");
        assetApplyService.save(assetApply);
        return "redirect:/apply/my-apply";
    }

    @GetMapping("/my-apply")
    public String myApply(Model model) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        List<AssetApply> applyList = assetApplyService.findByApplicantId(currentUser.getId());
        model.addAttribute("applyList", applyList);
        return "apply/my-apply";
    }

    @GetMapping("/approve-list")
    public String approveList(Model model) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        List<AssetApply> applyList = assetApplyService.findByApproverDepartment(currentUser.getDepartment());
        model.addAttribute("applyList", applyList);
        return "apply/approve-list";
    }

    @GetMapping("/approve/{id}")
    public String approve(@PathVariable("id") Integer id, Model model) {
        AssetApply assetApply = assetApplyService.findById(id);
        model.addAttribute("apply", assetApply);
        return "apply/approve";
    }

    @PostMapping("/approve")
    public String doApprove(AssetApply assetApply) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        AssetApply oldApply = assetApplyService.findById(assetApply.getId());
        oldApply.setApproverId(currentUser.getId());
        oldApply.setApproveTime(new Date());
        oldApply.setApproveStatus(assetApply.getApproveStatus());
        oldApply.setApproveComment(assetApply.getApproveComment());
        assetApplyService.update(oldApply);
        return "redirect:/apply/approve-list";
    }

    @GetMapping("/issue-list")
    public String issueList(Model model) {
        List<AssetApply> applyList = assetApplyService.findByCondition(null, null, "approved", null);
        model.addAttribute("applyList", applyList);
        return "apply/issue-list";
    }

    @GetMapping("/issue/{id}")
    public String issue(@PathVariable("id") Integer id, Model model) {
        AssetApply assetApply = assetApplyService.findById(id);
        model.addAttribute("apply", assetApply);
        return "apply/issue";
    }

    @PostMapping("/issue")
    public String doIssue(AssetApply assetApply) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        AssetApply oldApply = assetApplyService.findById(assetApply.getId());
        oldApply.setIssuerId(currentUser.getId());
        oldApply.setIssueTime(new Date());
        oldApply.setApproveStatus("issued");
        assetApplyService.update(oldApply);

        // 更新资产状态为已领用
        AssetInfo assetInfo = assetInfoService.findById(oldApply.getAssetId());
        assetInfo.setStatus("used");
        assetInfo.setDepartmentId(oldApply.getApplicantId());
        assetInfoService.update(assetInfo);

        return "redirect:/apply/issue-list";
    }

    @GetMapping("/history")
    public String history(@RequestParam(value = "assetName", required = false) String assetName,
                         @RequestParam(value = "applicantName", required = false) String applicantName,
                         @RequestParam(value = "approveStatus", required = false) String approveStatus,
                         Model model) {
        List<AssetApply> applyList = assetApplyService.findByCondition(assetName, applicantName, approveStatus);
        model.addAttribute("applyList", applyList);
        model.addAttribute("assetName", assetName);
        model.addAttribute("applicantName", applicantName);
        model.addAttribute("approveStatus", approveStatus);
        return "apply/history";
    }
}
