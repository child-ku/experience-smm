package com.essm.controller;

import com.essm.entity.TrainingRequirement;
import com.essm.service.TrainingRequirementService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/requirement")
public class TrainingRequirementController {
    
    @Autowired
    private TrainingRequirementService requirementService;
    
    @GetMapping("/list")
    public String list(Model model,
                       @RequestParam(defaultValue = "0") int page,
                       @RequestParam(defaultValue = "10") int size,
                       @RequestParam(defaultValue = "id") String sort,
                       @RequestParam(defaultValue = "asc") String dir) {
        
        Sort.Direction direction = dir.equals("desc") ? Sort.Direction.DESC : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(page, size, Sort.by(direction, sort));
        Page<TrainingRequirement> requirementPage = requirementService.findAll(pageable);
        
        model.addAttribute("requirementPage", requirementPage);
        model.addAttribute("currentPage", page);
        model.addAttribute("sort", sort);
        model.addAttribute("dir", dir);
        
        return "requirement/list";
    }
    
    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("requirement", new TrainingRequirement());
        return "requirement/add";
    }
    
    @PostMapping("/add")
    public String add(@ModelAttribute TrainingRequirement requirement) {
        requirement.setSubmitTime(new Date());
        requirement.setStatus("pending");
        requirementService.save(requirement);
        return "redirect:/requirement/list";
    }
    
    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Optional<TrainingRequirement> requirement = requirementService.findById(id);
        if (requirement.isPresent()) {
            model.addAttribute("requirement", requirement.get());
            return "requirement/edit";
        }
        return "redirect:/requirement/list";
    }
    
    @PostMapping("/edit")
    public String edit(@ModelAttribute TrainingRequirement requirement) {
        requirementService.save(requirement);
        return "redirect:/requirement/list";
    }
    
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        requirementService.deleteById(id);
        return "redirect:/requirement/list";
    }
    
    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        Optional<TrainingRequirement> requirement = requirementService.findById(id);
        if (requirement.isPresent()) {
            model.addAttribute("requirement", requirement.get());
            return "requirement/view";
        }
        return "redirect:/requirement/list";
    }
    
    @GetMapping("/pending")
    public String pendingRequirements(Model model) {
        List<TrainingRequirement> requirements = requirementService.findPendingRequirementsOrderedByPriority();
        model.addAttribute("requirements", requirements);
        return "requirement/pending";
    }
    
    @GetMapping("/approve/{id}")
    public String approveForm(@PathVariable Long id, Model model) {
        Optional<TrainingRequirement> requirement = requirementService.findById(id);
        if (requirement.isPresent()) {
            model.addAttribute("requirement", requirement.get());
            return "requirement/approve";
        }
        return "redirect:/requirement/list";
    }
    
    @PostMapping("/approve")
    public String approve(@RequestParam Long id,
                          @RequestParam Long approverId,
                          @RequestParam String approveRemark,
                          @RequestParam String status) {
        Optional<TrainingRequirement> requirementOpt = requirementService.findById(id);
        if (requirementOpt.isPresent()) {
            TrainingRequirement requirement = requirementOpt.get();
            requirement.setStatus(status);
            requirement.setApproverId(approverId);
            requirement.setApproveRemark(approveRemark);
            requirement.setApproveTime(new Date());
            requirementService.save(requirement);
        }
        return "redirect:/requirement/list";
    }
    
    @GetMapping("/search")
    public String search(Model model,
                         @RequestParam String keyword,
                         @RequestParam(defaultValue = "0") int page,
                         @RequestParam(defaultValue = "10") int size) {
        
        Pageable pageable = PageRequest.of(page, size);
        List<TrainingRequirement> requirements = requirementService.findByKeyword(keyword);
        
        model.addAttribute("requirements", requirements);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", page);
        
        return "requirement/search";
    }
}