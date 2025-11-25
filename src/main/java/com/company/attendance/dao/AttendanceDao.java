package com.company.attendance.dao;

import com.company.attendance.model.Attendance;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

public interface AttendanceDao {
    /**
     * 根据ID查询考勤记录
     * @param id 考勤记录ID
     * @return 考勤记录对象
     */
    Attendance findById(@Param("id") Integer id);

    /**
     * 根据用户ID查询考勤记录
     * @param userId 用户ID
     * @return 考勤记录列表
     */
    List<Attendance> findByUserId(@Param("userId") Integer userId);

    /**
     * 根据用户ID和日期范围查询考勤记录
     * @param userId 用户ID
     * @param startDate 开始日期
     * @param endDate 结束日期
     * @return 考勤记录列表
     */
    List<Attendance> findByUserIdAndDateRange(@Param("userId") Integer userId, @Param("startDate") Date startDate, @Param("endDate") Date endDate);

    /**
     * 查询所有考勤记录
     * @return 考勤记录列表
     */
    List<Attendance> findAll();

    /**
     * 插入考勤记录
     * @param attendance 考勤记录对象
     * @return 插入数量
     */
    int insert(Attendance attendance);

    /**
     * 更新考勤记录
     * @param attendance 考勤记录对象
     * @return 更新数量
     */
    int update(Attendance attendance);

    /**
     * 删除考勤记录
     * @param id 考勤记录ID
     * @return 删除数量
     */
    int delete(@Param("id") Integer id);
}
