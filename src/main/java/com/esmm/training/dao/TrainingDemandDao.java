package com.esmm.training.dao;

import com.esmm.training.model.TrainingDemand;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class TrainingDemandDao {

    @Autowired
    private SessionFactory sessionFactory;

    // 保存培训需求
    public void save(TrainingDemand trainingDemand) {
        sessionFactory.getCurrentSession().save(trainingDemand);
    }

    // 更新培训需求
    public void update(TrainingDemand trainingDemand) {
        sessionFactory.getCurrentSession().update(trainingDemand);
    }

    // 根据ID获取培训需求
    public TrainingDemand getById(Integer id) {
        return sessionFactory.getCurrentSession().get(TrainingDemand.class, id);
    }

    // 获取所有培训需求
    public List<TrainingDemand> getAll() {
        return sessionFactory.getCurrentSession().createQuery("from TrainingDemand").list();
    }

    // 根据状态获取培训需求
    public List<TrainingDemand> getByStatus(String status) {
        return sessionFactory.getCurrentSession().createQuery("from TrainingDemand where status = :status")
                .setParameter("status", status)
                .list();
    }

    // 根据部门获取培训需求
    public List<TrainingDemand> getByDepartment(String department) {
        return sessionFactory.getCurrentSession().createQuery("from TrainingDemand where department = :department")
                .setParameter("department", department)
                .list();
    }

    // 根据员工ID获取培训需求
    public List<TrainingDemand> getByEmployeeId(String employeeId) {
        return sessionFactory.getCurrentSession().createQuery("from TrainingDemand where employeeId = :employeeId")
                .setParameter("employeeId", employeeId)
                .list();
    }
}
