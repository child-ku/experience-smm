package com.esmm.service;

import com.esmm.model.DigitizationTask;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Map;

/**
 * 数字化采集任务管理服务接口
 */
public interface DigitizationTaskService {

    /**
     * 保存任务
     */
    DigitizationTask save(DigitizationTask task);

    /**
     * 根据ID查询任务
     */
    DigitizationTask findById(Long id);

    /**
     * 删除任务
     */
    void deleteById(Long id);

    /**
     * 分页查询任务列表
     */
    Page<DigitizationTask> findAll(Pageable pageable);

    /**
     * 条件查询任务
     */
    Page<DigitizationTask> findByCondition(Map<String, Object> condition, Pageable pageable);

    /**
     * 根据任务状态查询任务
     */
    List<DigitizationTask> findByStatus(DigitizationTask.TaskStatus status);

    /**
     * 根据技术员ID查询任务
     */
    List<DigitizationTask> findByTechnicianId(Long technicianId);

    /**
     * 根据古籍ID查询任务
     */
    DigitizationTask findByAncientBookId(Long ancientBookId);

    /**
     * 更新任务状态
     */
    void updateStatus(Long id, DigitizationTask.TaskStatus status);

    /**
     * 更新任务进度
     */
    void updateProgress(Long id, Integer progress);

    /**
     * 分配任务给技术员
     */
    void assignTask(Long taskId, Long technicianId, String technicianName);
}