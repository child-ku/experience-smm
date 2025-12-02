package com.esmm.repository;

import com.esmm.model.DigitizationTask;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 数字化采集任务数据访问接口
 */
@Repository
public interface DigitizationTaskRepository extends JpaRepository<DigitizationTask, Long>, JpaSpecificationExecutor<DigitizationTask> {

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
     * 根据设备ID查询任务
     */
    List<DigitizationTask> findByEquipmentId(Long equipmentId);
}