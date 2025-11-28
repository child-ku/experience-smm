package com.esmm.crm.controller;

import com.esmm.crm.entity.ContactPerson;
import com.esmm.crm.entity.ContactPositionHistory;
import com.esmm.crm.repository.ContactPositionHistoryRepository;
import com.esmm.crm.service.ContactPersonService;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.subject.Subject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/contact")
public class ContactPersonController {

    @Autowired
    private ContactPersonService contactPersonService;

    @Autowired
    private ContactPositionHistoryRepository positionHistoryRepository;

    @GetMapping("/list/{customerId}")
    public String list(@PathVariable Long customerId, Model model) {
        List<ContactPerson> contacts = contactPersonService.findByCustomerId(customerId);
        model.addAttribute("contacts", contacts);
        model.addAttribute("customerId", customerId);
        return "contact/list";
    }

    @GetMapping("/add/{customerId}")
    public String add(@PathVariable Long customerId, Model model) {
        ContactPerson contact = new ContactPerson();
        contact.setCustomerId(customerId);
        model.addAttribute("contact", contact);
        return "contact/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        ContactPerson contact = contactPersonService.findById(id);
        if (contact == null) {
            return "redirect:/customer/list";
        }
        model.addAttribute("contact", contact);
        return "contact/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute ContactPerson contact, RedirectAttributes redirectAttributes) {
        try {
            // Check if position changed for existing contact
            if (contact.getId() != null) {
                ContactPerson oldContact = contactPersonService.findById(contact.getId());
                if (oldContact != null && !equals(oldContact.getPosition(), contact.getPosition())) {
                    // Record position change history
                    String operator = getCurrentUsername();
                    contactPersonService.recordPositionChange(
                            contact.getId(),
                            oldContact.getPosition(),
                            contact.getPosition(),
                            "职位变更",
                            operator
                    );
                }
            }

            contactPersonService.save(contact);
            redirectAttributes.addFlashAttribute("success", "联系人保存成功");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "联系人保存失败：" + e.getMessage());
        }

        return "redirect:/contact/list/" + contact.getCustomerId();
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        ContactPerson contact = contactPersonService.findById(id);
        if (contact == null) {
            return "redirect:/customer/list";
        }
        Long customerId = contact.getCustomerId();

        try {
            contactPersonService.deleteById(id);
            redirectAttributes.addFlashAttribute("success", "联系人删除成功");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "联系人删除失败：" + e.getMessage());
        }

        return "redirect:/contact/list/" + customerId;
    }

    @GetMapping("/history/{contactId}")
    public String positionHistory(@PathVariable Long contactId, Model model) {
        List<ContactPositionHistory> historyList = positionHistoryRepository.findByContactId(contactId);
        ContactPerson contact = contactPersonService.findById(contactId);
        model.addAttribute("historyList", historyList);
        model.addAttribute("contact", contact);
        return "contact/history";
    }

    private boolean equals(String s1, String s2) {
        if (s1 == null && s2 == null) return true;
        if (s1 == null || s2 == null) return false;
        return s1.equals(s2);
    }

    private String getCurrentUsername() {
        Subject subject = SecurityUtils.getSubject();
        if (subject != null && subject.getPrincipal() != null) {
            return ((com.esmm.crm.entity.SysUser) subject.getPrincipal()).getUsername();
        }
        return "未知用户";
    }
}
