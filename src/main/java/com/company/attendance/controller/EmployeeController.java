package com.company.attendance.controller;

import com.company.attendance.model.Attendance;
import com.company.attendance.model.User;
import com.company.attendance.service.AttendanceService;
import com.company.attendance.service.UserService;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authz.annotation.RequiresRoles;
import org.apache.shiro.subject.Subject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/employee")
@RequiresRoles("employee")
public class EmployeeController {

    @Autowired
    private AttendanceService attendanceService;

    @Autowired
    private UserService userService;

    @GetMapping("/attendances")
    public String listAttendances(Model model) {
        Subject subject = SecurityUtils.getSubject();
        String username = (String) subject.getPrincipal();
        User user = userService.findByUsername(username);

        List<Attendance> attendances = attendanceService.findByUserId(user.getId());
        model.addAttribute("attendances", attendances);
        return "employee/attendance-list";
    }
}
