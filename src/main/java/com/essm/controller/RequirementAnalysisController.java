package com.essm.controller;

import com.essm.entity.RequirementAnalysis;
import com.essm.service.RequirementAnalysisService;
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
@RequestMapping("/analysis")
public class RequirementAnalysisController {
    
    @Autowired
    private RequirementAnalysisService analysisService;
    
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
        Page<RequirementAnalysis> analysisPage = analysisService.findAll(pageable);
        
        model.addAttribute("analysisPage", analysisPage);
        model.addAttribute("currentPage", page);
        model.addAttribute("sort", sort);
        model.addAttribute("dir", dir);
        
        return "analysis/list";
    }
    
    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("analysis", new RequirementAnalysis());
        return "analysis/add";
    }
    
    @PostMapping("/add")
    public String add(@ModelAttribute RequirementAnalysis analysis) {
        analysisService.save(analysis);
        return "redirect:/analysis/list";
    }
    
    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Optional<RequirementAnalysis> analysis = analysisService.findById(id);
        if (analysis.isPresent()) {
            model.addAttribute("analysis", analysis.get());
            return "analysis/edit";
        }
        return "redirect:/analysis/list";
    }
    
    @PostMapping("/edit")
    public String edit(@ModelAttribute RequirementAnalysis analysis) {
        analysisService.save(analysis);
        return "redirect:/analysis/list";
    }
    
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        analysisService.deleteById(id);
        return "redirect:/analysis/list";
    }
    
    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        Optional<RequirementAnalysis> analysis = analysisService.findById(id);
        if (analysis.isPresent()) {
            model.addAttribute("analysis", analysis.get());
            return "analysis/view";
        }
        return "redirect:/analysis/list";
    }
    
    @GetMapping("/generate")
    public String generateForm(Model model) {
        // 准备生成分析报告所需的表单数据
        return "analysis/generate";
    }
    
    @PostMapping("/generate")
    public String generate(@RequestParam String title,
                           @RequestParam String analysisPeriod,
                           @RequestParam Long analystId) {
        
        // 创建新的分析报告
        RequirementAnalysis analysis = new RequirementAnalysis(title, analystId);
        analysis.setAnalysisPeriod(analysisPeriod);
        
        // 统计需求数据
        long totalRequirements = requirementService.countByStatus("approved") + 
                                 requirementService.countByStatus("pending") + 
                                 requirementService.countByStatus("rejected");
        
        long approvedRequirements = requirementService.countByStatus("approved");
        long pendingRequirements = requirementService.countByStatus("pending");
        long rejectedRequirements = requirementService.countByStatus("rejected");
        
        analysis.setTotalRequirements((int) totalRequirements);
        analysis.setApprovedRequirements((int) approvedRequirements);
        analysis.setPendingRequirements((int) pendingRequirements);
        analysis.setRejectedRequirements((int) rejectedRequirements);
        
        // 这里可以添加更复杂的分析逻辑，如按类型、部门、优先级等分析
        
        analysisService.save(analysis);
        
        return "redirect:/analysis/list";
    }
    
    @GetMapping("/search")
    public String search(Model model,
                         @RequestParam String keyword,
                         @RequestParam(defaultValue = "0") int page,
                         @RequestParam(defaultValue = "10") int size) {
        
        Pageable pageable = PageRequest.of(page, size);
        List<RequirementAnalysis> analyses = analysisService.findByKeyword(keyword);
        
        model.addAttribute("analyses", analyses);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", page);
        
        return "analysis/search";
    }
}