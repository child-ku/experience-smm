package com.company.attendance.controller;

import com.company.attendance.model.Attendance;
import com.company.attendance.model.User;
import com.company.attendance.service.AttendanceService;
import com.company.attendance.service.UserService;
import org.apache.shiro.authz.annotation.RequiresRoles;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/hr")
@RequiresRoles("hr")
public class HrController {

    @Autowired
    private AttendanceService attendanceService;

    @Autowired
    private UserService userService;

    @RequestMapping(value = "/attendances", method = RequestMethod.GET)
    public String listAttendances(Model model) {
        List<Attendance> attendances = attendanceService.findAll();
        model.addAttribute("attendances", attendances);
        return "hr/attendanceList";
    }

    @RequestMapping(value = "/attendances/add", method = RequestMethod.GET)
    public String addAttendanceForm(Model model) {
        List<User> users = userService.findAll();
        model.addAttribute("users", users);
        model.addAttribute("attendance", new Attendance());
        return "hr/attendanceForm";
    }

    @RequestMapping(value = "/attendances/add", method = RequestMethod.POST)
    public String addAttendance(@ModelAttribute Attendance attendance) {
        attendanceService.save(attendance);
        return "redirect:/hr/attendances";
    }

    @RequestMapping(value = "/attendances/edit/{id}", method = RequestMethod.GET)
    public String editAttendanceForm(@PathVariable Integer id, Model model) {
        Attendance attendance = attendanceService.findById(id);
        List<User> users = userService.findAll();
        model.addAttribute("users", users);
        model.addAttribute("attendance", attendance);
        return "hr/attendanceForm";
    }

    @RequestMapping(value = "/attendances/edit/{id}", method = RequestMethod.POST)
    public String editAttendance(@PathVariable Integer id, @ModelAttribute Attendance attendance) {
        attendance.setId(id);
        attendanceService.update(attendance);
        return "redirect:/hr/attendances";
    }

    @RequestMapping(value = "/attendances/delete/{id}", method = RequestMethod.GET)
    public String deleteAttendance(@PathVariable Integer id) {
        attendanceService.delete(id);
        return "redirect:/hr/attendances";
    }
}