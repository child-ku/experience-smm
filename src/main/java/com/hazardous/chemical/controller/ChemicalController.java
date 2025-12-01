package com.hazardous.chemical.controller;

import com.hazardous.chemical.entity.Chemical;
import com.hazardous.chemical.service.ChemicalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/chemical")
public class ChemicalController {

    @Autowired
    private ChemicalService chemicalService;

    @GetMapping("/list")
    public String list(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        List<Chemical> chemicals = chemicalService.findAll();
        model.addAttribute("chemicals", chemicals);
        return "chemical/list";
    }

    @GetMapping("/add")
    public String add(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        model.addAttribute("chemical", new Chemical());
        return "chemical/add";
    }

    @PostMapping("/add")
    public String doAdd(@ModelAttribute Chemical chemical, Model model) {
        try {
            chemicalService.save(chemical);
            return "redirect:/chemical/list";
        } catch (Exception e) {
            model.addAttribute("error", "添加失败：" + e.getMessage());
            model.addAttribute("chemical", chemical);
            return "chemical/add";
        }
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        Chemical chemical = chemicalService.findById(id);
        model.addAttribute("chemical", chemical);
        return "chemical/edit";
    }

    @PostMapping("/edit/{id}")
    public String doEdit(@PathVariable Long id, @ModelAttribute Chemical chemical, Model model) {
        try {
            chemical.setId(id);
            chemicalService.save(chemical);
            return "redirect:/chemical/list";
        } catch (Exception e) {
            model.addAttribute("error", "修改失败：" + e.getMessage());
            model.addAttribute("chemical", chemical);
            return "chemical/edit";
        }
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        chemicalService.deleteById(id);
        return "redirect:/chemical/list";
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        Chemical chemical = chemicalService.findById(id);
        model.addAttribute("chemical", chemical);
        return "chemical/view";
    }
}
