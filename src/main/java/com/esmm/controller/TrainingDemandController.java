package com.esmm.controller;

import com.esmm.entity.TrainingDemand;
import com.esmm.entity.User;
import com.esmm.service.TrainingDemandService;
import org.apache.shiro.SecurityUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/demand")
public class TrainingDemandController {

    @Autowired
    private TrainingDemandService trainingDemandService;

    @GetMapping("/submit")
    public String submitDemand() {
        return "demand/submit";
    }

    @PostMapping("/submit")
    public String doSubmitDemand(@RequestParam String demandType, @RequestParam String title, 
                               @RequestParam String content, Model model) {
        User user = (User) SecurityUtils.getSubject().getSession().getAttribute("currentUser");

        TrainingDemand demand = new TrainingDemand();
        demand.setDemandType(demandType);
        demand.setTitle(title);
        demand.setContent(content);
        demand.setDepartment(user.getDepartment());
        demand.setProposerId(user.getId());
        demand.setProposerName(user.getName());
        demand.setProposeTime(new Date());
        demand.setStatus("PENDING");

        trainingDemandService.save(demand);
        model.addAttribute("message", "培训需求提交成功");
        return "demand/submit";
    }

    @GetMapping("/my")
    public String myDemands(Model model) {
        User user = (User) SecurityUtils.getSubject().getSession().getAttribute("currentUser");
        List<TrainingDemand> demands = trainingDemandService.findByProposerId(user.getId());
        model.addAttribute("demands", demands);
        return "demand/my";
    }

    @GetMapping("/approve/list")
    public String approveList(Model model) {
        List<TrainingDemand> demands = trainingDemandService.findByStatus("PENDING");
        model.addAttribute("demands", demands);
        return "demand/approve_list";
    }

    @GetMapping("/approve/{id}")
    public String approveDemand(@PathVariable Long id, Model model) {
        TrainingDemand demand = trainingDemandService.findById(id);
        model.addAttribute("demand", demand);
        return "demand/approve";
    }

    @PostMapping("/approve/{id}")
    public String doApproveDemand(@PathVariable Long id, @RequestParam String status, 
                                 @RequestParam String approvalComment, Model model) {
        User user = (User) SecurityUtils.getSubject().getSession().getAttribute("currentUser");
        TrainingDemand demand = trainingDemandService.findById(id);

        demand.setStatus(status);
        demand.setApprovalComment(approvalComment);
        demand.setApproverId(user.getId());
        demand.setApproverName(user.getName());
        demand.setApprovalTime(new Date());

        trainingDemandService.save(demand);
        model.addAttribute("message", "审批完成");
        return "redirect:/demand/approve/list";
    }

    @GetMapping("/analysis")
    public String demandAnalysis(Model model) {
        List<TrainingDemand> allDemands = trainingDemandService.findAll();
        List<TrainingDemand> pendingDemands = trainingDemandService.findByStatus("PENDING");
        List<TrainingDemand> approvedDemands = trainingDemandService.findByStatus("APPROVED");
        List<TrainingDemand> rejectedDemands = trainingDemandService.findByStatus("REJECTED");
        List<TrainingDemand> surveyDemands = trainingDemandService.findByDemandType("SURVEY");
        List<TrainingDemand> individualDemands = trainingDemandService.findByDemandType("INDIVIDUAL");

        model.addAttribute("totalDemands", allDemands.size());
        model.addAttribute("pendingDemands", pendingDemands.size());
        model.addAttribute("approvedDemands", approvedDemands.size());
        model.addAttribute("rejectedDemands", rejectedDemands.size());
        model.addAttribute("surveyDemands", surveyDemands.size());
        model.addAttribute("individualDemands", individualDemands.size());
        model.addAttribute("allDemands", allDemands);

        return "demand/analysis";
    }
}
