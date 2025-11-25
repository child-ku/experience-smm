package com.company.attendance.dao;

import com.company.attendance.model.Attendance;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

public interface AttendanceDao {
    Attendance findById(@Param("id") Integer id);
    List<Attendance> findByUserId(@Param("userId") Integer userId);
    List<Attendance> findByUserIdAndDate(@Param("userId") Integer userId, @Param("attendanceDate") Date attendanceDate);
    List<Attendance> findAll();
    void insert(Attendance attendance);
    void update(Attendance attendance);
    void delete(@Param("id") Integer id);
}