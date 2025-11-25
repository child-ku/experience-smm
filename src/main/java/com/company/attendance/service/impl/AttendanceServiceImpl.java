package com.company.attendance.service.impl;

import com.company.attendance.dao.AttendanceDao;
import com.company.attendance.model.Attendance;
import com.company.attendance.service.AttendanceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Transactional
public class AttendanceServiceImpl implements AttendanceService {

    @Autowired
    private AttendanceDao attendanceDao;

    @Override
    public Attendance findById(Integer id) {
        return attendanceDao.findById(id);
    }

    @Override
    public List<Attendance> findByUserId(Integer userId) {
        return attendanceDao.findByUserId(userId);
    }

    @Override
    public List<Attendance> findByUserIdAndDate(Integer userId, Date attendanceDate) {
        return attendanceDao.findByUserIdAndDate(userId, attendanceDate);
    }

    @Override
    public List<Attendance> findAll() {
        return attendanceDao.findAll();
    }

    @Override
    public void save(Attendance attendance) {
        attendanceDao.insert(attendance);
    }

    @Override
    public void update(Attendance attendance) {
        attendanceDao.update(attendance);
    }

    @Override
    public void delete(Integer id) {
        attendanceDao.delete(id);
    }
}