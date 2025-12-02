package com.esmm.service.impl;

import com.esmm.model.DigitizationTask;
import com.esmm.repository.DigitizationTaskRepository;
import com.esmm.service.DigitizationTaskService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 数字化采集任务管理服务实现类
 */
@Service
@Transactional
public class DigitizationTaskServiceImpl implements DigitizationTaskService {

    @Autowired
    private DigitizationTaskRepository digitizationTaskRepository;

    @Override
    public DigitizationTask save(DigitizationTask task) {
        if (task.getId() == null) {
            task.setProgress(0);
            task.setStatus(DigitizationTask.TaskStatus.PENDING);
        }
        return digitizationTaskRepository.save(task);
    }

    @Override
    @Transactional(readOnly = true)
    public DigitizationTask findById(Long id) {
        return digitizationTaskRepository.findById(id).orElse(null);
    }

    @Override
    public void deleteById(Long id) {
        digitizationTaskRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DigitizationTask> findAll(Pageable pageable) {
        return digitizationTaskRepository.findAll(pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DigitizationTask> findByCondition(Map<String, Object> condition, Pageable pageable) {
        Specification<DigitizationTask> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (condition.containsKey("taskName") && condition.get("taskName") != null) {
                predicates.add(cb.like(root.get("taskName"), "%" + condition.get("taskName") + "%"));
            }
            if (condition.containsKey("status") && condition.get("status") != null) {
                predicates.add(cb.equal(root.get("status"), condition.get("status")));
            }
            if (condition.containsKey("technicianId") && condition.get("technicianId") != null) {
                predicates.add(cb.equal(root.get("technicianId"), condition.get("technicianId")));
            }
            if (condition.containsKey("equipmentId") && condition.get("equipmentId") != null) {
                predicates.add(cb.equal(root.get("equipmentId"), condition.get("equipmentId")));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };

        return digitizationTaskRepository.findAll(spec, pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public List<DigitizationTask> findByStatus(DigitizationTask.TaskStatus status) {
        return digitizationTaskRepository.findByStatus(status);
    }

    @Override
    @Transactional(readOnly = true)
    public List<DigitizationTask> findByTechnicianId(Long technicianId) {
        return digitizationTaskRepository.findByTechnicianId(technicianId);
    }

    @Override
    @Transactional(readOnly = true)
    public DigitizationTask findByAncientBookId(Long ancientBookId) {
        return digitizationTaskRepository.findByAncientBookId(ancientBookId);
    }

    @Override
    public void updateStatus(Long id, DigitizationTask.TaskStatus status) {
        DigitizationTask task = findById(id);
        if (task != null) {
            task.setStatus(status);
            if (status == DigitizationTask.TaskStatus.COMPLETED) {
                task.setEndTime(new Date());
                task.setProgress(100);
            } else if (status == DigitizationTask.TaskStatus.IN_PROGRESS && task.getStartTime() == null) {
                task.setStartTime(new Date());
            }
            digitizationTaskRepository.save(task);
        }
    }

    @Override
    public void updateProgress(Long id, Integer progress) {
        DigitizationTask task = findById(id);
        if (task != null) {
            task.setProgress(progress);
            if (progress >= 100) {
                task.setProgress(100);
                task.setStatus(DigitizationTask.TaskStatus.COMPLETED);
                task.setEndTime(new Date());
            }
            digitizationTaskRepository.save(task);
        }
    }

    @Override
    public void assignTask(Long taskId, Long technicianId, String technicianName) {
        DigitizationTask task = findById(taskId);
        if (task != null) {
            task.setTechnicianId(technicianId);
            task.setTechnicianName(technicianName);
            task.setStatus(DigitizationTask.TaskStatus.IN_PROGRESS);
            if (task.getStartTime() == null) {
                task.setStartTime(new Date());
            }
            digitizationTaskRepository.save(task);
        }
    }
}