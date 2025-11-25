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

import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/hr")
@RequiresRoles("hr")
public class HrController {

    @Autowired
    private AttendanceService attendanceService;

    @Autowired
    private UserService userService;

    @GetMapping("/attendances")
    public String listAttendances(Model model) {
        List<Attendance> attendances = attendanceService.findAll();
        model.addAttribute("attendances", attendances);
        return "hr/attendance-list";
    }

    @GetMapping("/attendances/add")
    public String addAttendanceForm(Model model) {
        List<User> users = userService.findAll();
        model.addAttribute("users", users);
        model.addAttribute("attendance", new Attendance());
        return "hr/attendance-form";
    }

    @PostMapping("/attendances/save")
    public String saveAttendance(@ModelAttribute Attendance attendance) {
        if (attendance.getId() == null) {
            attendanceService.save(attendance);
        } else {
            attendanceService.update(attendance);
        }
        return "redirect:/hr/attendances";
    }

    @GetMapping("/attendances/edit/{id}")
    public String editAttendanceForm(@PathVariable Integer id, Model model) {
        Attendance attendance = attendanceService.findById(id);
        List<User> users = userService.findAll();
        model.addAttribute("users", users);
        model.addAttribute("attendance", attendance);
        return "hr/attendance-form";
    }

    @GetMapping("/attendances/delete/{id}")
    public String deleteAttendance(@PathVariable Integer id) {
        attendanceService.delete(id);
        return "redirect:/hr/attendances";
    }
}
