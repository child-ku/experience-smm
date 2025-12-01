package com.hazardous.chemical.controller;

import com.hazardous.chemical.entity.PurchaseApplication;
import com.hazardous.chemical.service.PurchaseApplicationService;
import com.hazardous.chemical.service.ChemicalService;
import com.hazardous.chemical.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/purchase")
public class PurchaseApplicationController {

    @Autowired
    private PurchaseApplicationService purchaseApplicationService;

    @Autowired
    private ChemicalService chemicalService;

    @Autowired
    private SupplierService supplierService;

    @GetMapping("/list")
    public String list(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        List<PurchaseApplication> purchaseApplications = purchaseApplicationService.findAll();
        model.addAttribute("purchaseApplications", purchaseApplications);
        return "purchase/list";
    }

    @GetMapping("/add")
    public String add(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        model.addAttribute("purchaseApplication", new PurchaseApplication());
        model.addAttribute("chemicals", chemicalService.findAll());
        model.addAttribute("suppliers", supplierService.findAll());
        return "purchase/add";
    }

    @PostMapping("/add")
    public String doAdd(@ModelAttribute PurchaseApplication purchaseApplication, Model model, HttpSession session) {
        try {
            // 这里需要注意：applicant应该是User对象，而不是字符串
            // 由于session中只存储了用户名，我们需要根据用户名查询User对象
            // 暂时注释掉，因为我们还没有实现根据用户名查询User的方法
            // User applicant = userService.findByUsername((String) session.getAttribute("user"));
            // purchaseApplication.setApplicant(applicant);
            purchaseApplication.setCreateTime(new Date());
            purchaseApplication.setUpdateTime(new Date());
            purchaseApplication.setStatus("待审批");
            purchaseApplicationService.save(purchaseApplication);
            return "redirect:/purchase/list";
        } catch (Exception e) {
            model.addAttribute("error", "添加失败：" + e.getMessage());
            model.addAttribute("purchaseApplication", purchaseApplication);
            model.addAttribute("chemicals", chemicalService.findAll());
            model.addAttribute("suppliers", supplierService.findAll());
            return "purchase/add";
        }
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        PurchaseApplication purchaseApplication = purchaseApplicationService.findById(id);
        model.addAttribute("purchaseApplication", purchaseApplication);
        model.addAttribute("chemicals", chemicalService.findAll());
        model.addAttribute("suppliers", supplierService.findAll());
        return "purchase/edit";
    }

    @PostMapping("/edit/{id}")
    public String doEdit(@PathVariable Long id, @ModelAttribute PurchaseApplication purchaseApplication, Model model) {
        try {
            purchaseApplication.setId(id);
            purchaseApplicationService.save(purchaseApplication);
            return "redirect:/purchase/list";
        } catch (Exception e) {
            model.addAttribute("error", "修改失败：" + e.getMessage());
            model.addAttribute("purchaseApplication", purchaseApplication);
            model.addAttribute("chemicals", chemicalService.findAll());
            model.addAttribute("suppliers", supplierService.findAll());
            return "purchase/edit";
        }
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        purchaseApplicationService.deleteById(id);
        return "redirect:/purchase/list";
    }

    @GetMapping("/approve/{id}")
    public String approve(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        PurchaseApplication purchaseApplication = purchaseApplicationService.findById(id);
        // 这里需要注意：manager应该是User对象，而不是字符串
        // 由于session中只存储了用户名，我们需要根据用户名查询User对象
        // 暂时注释掉，因为我们还没有实现根据用户名查询User的方法
        // User manager = userService.findByUsername((String) session.getAttribute("user"));
        // purchaseApplication.setManager(manager);
        purchaseApplication.setManagerTime(new Date());
        purchaseApplication.setStatus("已批准");
        purchaseApplicationService.save(purchaseApplication);
        return "redirect:/purchase/list";
    }

    @GetMapping("/reject/{id}")
    public String reject(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        PurchaseApplication purchaseApplication = purchaseApplicationService.findById(id);
        // 这里需要注意：manager应该是User对象，而不是字符串
        // 由于session中只存储了用户名，我们需要根据用户名查询User对象
        // 暂时注释掉，因为我们还没有实现根据用户名查询User的方法
        // User manager = userService.findByUsername((String) session.getAttribute("user"));
        // purchaseApplication.setManager(manager);
        purchaseApplication.setManagerTime(new Date());
        purchaseApplication.setStatus("已拒绝");
        purchaseApplicationService.save(purchaseApplication);
        return "redirect:/purchase/list";
    }
}
