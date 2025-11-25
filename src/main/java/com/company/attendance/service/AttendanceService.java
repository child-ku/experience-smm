package com.company.attendance.service;

import com.company.attendance.model.Attendance;

import java.util.Date;
import java.util.List;

public interface AttendanceService {
    Attendance findById(Integer id);
    List<Attendance> findByUserId(Integer userId);
    List<Attendance> findByUserIdAndDate(Integer userId, Date attendanceDate);
    List<Attendance> findAll();
    void save(Attendance attendance);
    void update(Attendance attendance);
    void delete(Integer id);
}