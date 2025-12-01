package com.hazard.controller;

import com.hazard.entity.Chemical;
import com.hazard.service.ChemicalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/chemical")
public class ChemicalController {

    @Autowired
    private ChemicalService chemicalService;

    @GetMapping("/list")
    public String list(Model model) {
        List<Chemical> chemicals = chemicalService.findAll();
        model.addAttribute("chemicals", chemicals);
        return "chemical/list"; // 对应chemical/list.jsp页面
    }

    @GetMapping("/add")
    public String addPage() {
        return "chemical/add"; // 对应chemical/add.jsp页面
    }

    @PostMapping("/add")
    public String add(@ModelAttribute Chemical chemical) {
        chemical.setCreateTime(new Date());
        chemical.setUpdateTime(new Date());
        chemical.setCreator("admin"); // 实际项目中应该从登录用户获取
        chemicalService.save(chemical);
        return "redirect:/chemical/list"; // 添加成功后跳转到列表页
    }

    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Long id, Model model) {
        Chemical chemical = chemicalService.findById(id);
        model.addAttribute("chemical", chemical);
        return "chemical/edit"; // 对应chemical/edit.jsp页面
    }

    @PostMapping("/edit")
    public String edit(@ModelAttribute Chemical chemical) {
        Chemical existingChemical = chemicalService.findById(chemical.getId());
        if (existingChemical != null) {
            existingChemical.setCasNumber(chemical.getCasNumber());
            existingChemical.setChineseName(chemical.getChineseName());
            existingChemical.setEnglishName(chemical.getEnglishName());
            existingChemical.setMolecularFormula(chemical.getMolecularFormula());
            existingChemical.setHazardCategory(chemical.getHazardCategory());
            existingChemical.setStorageTemperature(chemical.getStorageTemperature());
            existingChemical.setStorageHumidity(chemical.getStorageHumidity());
            existingChemical.setVentilationRequirement(chemical.getVentilationRequirement());
            existingChemical.setOtherRequirements(chemical.getOtherRequirements());
            existingChemical.setEmergencyProcedure(chemical.getEmergencyProcedure());
            existingChemical.setMsdsFilePath(chemical.getMsdsFilePath());
            existingChemical.setMsdsVersion(chemical.getMsdsVersion());
            existingChemical.setUpdateTime(new Date());
            chemicalService.save(existingChemical);
        }
        return "redirect:/chemical/list"; // 编辑成功后跳转到列表页
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        chemicalService.deleteById(id);
        return "redirect:/chemical/list"; // 删除成功后跳转到列表页
    }

    @GetMapping("/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        Chemical chemical = chemicalService.findById(id);
        model.addAttribute("chemical", chemical);
        return "chemical/view"; // 对应chemical/view.jsp页面
    }
}
