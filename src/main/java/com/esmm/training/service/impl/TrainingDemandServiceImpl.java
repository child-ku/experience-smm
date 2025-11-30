package com.esmm.training.service.impl;

import com.esmm.training.dao.TrainingDemandDao;
import com.esmm.training.model.TrainingDemand;
import com.esmm.training.service.TrainingDemandService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Transactional
public class TrainingDemandServiceImpl implements TrainingDemandService {

    @Autowired
    private TrainingDemandDao trainingDemandDao;

    @Override
    public void submitDemand(TrainingDemand trainingDemand) {
        trainingDemand.setProposedTime(new Date());
        trainingDemand.setStatus("待审批");
        trainingDemandDao.save(trainingDemand);
    }

    @Override
    public void approveDemand(Integer id, String status, String comment) {
        TrainingDemand trainingDemand = trainingDemandDao.getById(id);
        if (trainingDemand != null) {
            trainingDemand.setStatus(status);
            trainingDemand.setApprovalComment(comment);
            trainingDemand.setApprovedTime(new Date());
            trainingDemandDao.update(trainingDemand);
        }
    }

    @Override
    public TrainingDemand getDemandById(Integer id) {
        return trainingDemandDao.getById(id);
    }

    @Override
    public List<TrainingDemand> getAllDemands() {
        return trainingDemandDao.getAll();
    }

    @Override
    public List<TrainingDemand> getPendingDemands() {
        return trainingDemandDao.getByStatus("待审批");
    }

    @Override
    public List<TrainingDemand> getDemandsByDepartment(String department) {
        return trainingDemandDao.getByDepartment(department);
    }

    @Override
    public List<TrainingDemand> getDemandsByEmployeeId(String employeeId) {
        return trainingDemandDao.getByEmployeeId(employeeId);
    }

    @Override
    public String generateAnalysisReport() {
        // 这里只是一个示例，实际项目中需要根据具体需求生成详细的分析报告
        List<TrainingDemand> allDemands = trainingDemandDao.getAll();
        List<TrainingDemand> approvedDemands = trainingDemandDao.getByStatus("已批准");
        List<TrainingDemand> rejectedDemands = trainingDemandDao.getByStatus("已拒绝");

        StringBuilder report = new StringBuilder();
        report.append("培训需求分析报告\n");
        report.append("===================\n");
        report.append("总需求数：").append(allDemands.size()).append("\n");
        report.append("已批准：").append(approvedDemands.size()).append("\n");
        report.append("已拒绝：").append(rejectedDemands.size()).append("\n");
        report.append("待审批：").append(allDemands.size() - approvedDemands.size() - rejectedDemands.size()).append("\n");

        return report.toString();
    }
}
