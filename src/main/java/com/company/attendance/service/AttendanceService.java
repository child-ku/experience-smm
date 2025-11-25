package com.company.attendance.service;

import com.company.attendance.model.Attendance;

import java.util.Date;
import java.util.List;

public interface AttendanceService {
    /**
     * 根据ID查询考勤记录
     * @param id 考勤记录ID
     * @return 考勤记录对象
     */
    Attendance findById(Integer id);

    /**
     * 根据用户ID查询考勤记录
     * @param userId 用户ID
     * @return 考勤记录列表
     */
    List<Attendance> findByUserId(Integer userId);

    /**
     * 根据用户ID和日期范围查询考勤记录
     * @param userId 用户ID
     * @param startDate 开始日期
     * @param endDate 结束日期
     * @return 考勤记录列表
     */
    List<Attendance> findByUserIdAndDateRange(Integer userId, Date startDate, Date endDate);

    /**
     * 查询所有考勤记录
     * @return 考勤记录列表
     */
    List<Attendance> findAll();

    /**
     * 保存考勤记录
     * @param attendance 考勤记录对象
     * @return 保存后的考勤记录对象
     */
    Attendance save(Attendance attendance);

    /**
     * 更新考勤记录
     * @param attendance 考勤记录对象
     * @return 更新后的考勤记录对象
     */
    Attendance update(Attendance attendance);

    /**
     * 删除考勤记录
     * @param id 考勤记录ID
     */
    void delete(Integer id);
}
