package com.esmm.training.service;

import com.esmm.training.model.TrainingDemand;

import java.util.List;

public interface TrainingDemandService {

    // 提交培训需求
    void submitDemand(TrainingDemand trainingDemand);

    // 审批培训需求
    void approveDemand(Integer id, String status, String comment);

    // 根据ID获取培训需求
    TrainingDemand getDemandById(Integer id);

    // 获取所有培训需求
    List<TrainingDemand> getAllDemands();

    // 获取待审批的培训需求
    List<TrainingDemand> getPendingDemands();

    // 根据部门获取培训需求
    List<TrainingDemand> getDemandsByDepartment(String department);

    // 根据员工ID获取培训需求
    List<TrainingDemand> getDemandsByEmployeeId(String employeeId);

    // 生成需求分析报告
    String generateAnalysisReport();
}
