package com.essm.controller;

import com.essm.entity.TrainingSurvey;
import com.essm.service.TrainingSurveyService;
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
@RequestMapping("/survey")
public class TrainingSurveyController {
    
    @Autowired
    private TrainingSurveyService surveyService;
    
    @GetMapping("/list")
    public String list(Model model,
                       @RequestParam(defaultValue = "0") int page,
                       @RequestParam(defaultValue = "10") int size,
                       @RequestParam(defaultValue = "id") String sort,
                       @RequestParam(defaultValue = "asc") String dir) {
        
        Sort.Direction direction = dir.equals("desc") ? Sort.Direction.DESC : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(page, size, Sort.by(direction, sort));
        Page<TrainingSurvey> surveyPage = surveyService.findAll(pageable);
        
        model.addAttribute("surveyPage", surveyPage);
        model.addAttribute("currentPage", page);
        model.addAttribute("sort", sort);
        model.addAttribute("dir", dir);
        
        return "survey/list";
    }
    
    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("survey", new TrainingSurvey());
        return "survey/add";
    }
    
    @PostMapping("/add")
    public String add(@ModelAttribute TrainingSurvey survey) {
        surveyService.save(survey);
        return "redirect:/survey/list";
    }
    
    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Optional<TrainingSurvey> survey = surveyService.findById(id);
        if (survey.isPresent()) {
            model.addAttribute("survey", survey.get());
            return "survey/edit";
        }
        return "redirect:/survey/list";
    }
    
    @PostMapping("/edit")
    public String edit(@ModelAttribute TrainingSurvey survey) {
        surveyService.save(survey);
        return "redirect:/survey/list";
    }
    
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        surveyService.deleteById(id);
        return "redirect:/survey/list";
    }
    
    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        Optional<TrainingSurvey> survey = surveyService.findById(id);
        if (survey.isPresent()) {
            model.addAttribute("survey", survey.get());
            return "survey/view";
        }
        return "redirect:/survey/list";
    }
    
    @GetMapping("/active")
    public String activeSurveys(Model model) {
        List<TrainingSurvey> surveys = surveyService.findActiveSurveys();
        model.addAttribute("surveys", surveys);
        return "survey/active";
    }
    
    @GetMapping("/search")
    public String search(Model model,
                         @RequestParam String keyword,
                         @RequestParam(defaultValue = "0") int page,
                         @RequestParam(defaultValue = "10") int size) {
        
        Pageable pageable = PageRequest.of(page, size);
        List<TrainingSurvey> surveys = surveyService.findByKeyword(keyword);
        
        model.addAttribute("surveys", surveys);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", page);
        
        return "survey/search";
    }
}