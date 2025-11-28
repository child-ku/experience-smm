package com.esmm.crm.controller;

import com.esmm.crm.entity.ContactPerson;
import com.esmm.crm.service.ContactPersonService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class IndexController {

    @Autowired
    private ContactPersonService contactPersonService;

    @GetMapping("/index")
    public String index(Model model) {
        // Get upcoming birthdays (next 7 days)
        List<ContactPerson> upcomingBirthdays = contactPersonService.findUpcomingBirthdays();
        model.addAttribute("upcomingBirthdays", upcomingBirthdays);
        return "index";
    }
}
