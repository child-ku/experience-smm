package com.essm.service;

import com.essm.entity.TrainingRequirement;
import com.essm.repository.TrainingRequirementRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class TrainingRequirementService {
    
    @Autowired
    private TrainingRequirementRepository trainingRequirementRepository;
    
    public TrainingRequirement save(TrainingRequirement requirement) {
        return trainingRequirementRepository.save(requirement);
    }
    
    public Optional<TrainingRequirement> findById(Long id) {
        return trainingRequirementRepository.findById(id);
    }
    
    public List<TrainingRequirement> findAll() {
        return trainingRequirementRepository.findAll();
    }
    
    public Page<TrainingRequirement> findAll(Pageable pageable) {
        return trainingRequirementRepository.findAll(pageable);
    }
    
    public void deleteById(Long id) {
        trainingRequirementRepository.deleteById(id);
    }
    
    public List<TrainingRequirement> findByProposerId(Long proposerId) {
        return trainingRequirementRepository.findByProposerId(proposerId);
    }
    
    public List<TrainingRequirement> findByDepartmentId(Long departmentId) {
        return trainingRequirementRepository.findByDepartmentId(departmentId);
    }
    
    public List<TrainingRequirement> findByStatus(String status) {
        return trainingRequirementRepository.findByStatus(status);
    }
    
    public List<TrainingRequirement> findByTrainingType(String trainingType) {
        return trainingRequirementRepository.findByTrainingType(trainingType);
    }
    
    public List<TrainingRequirement> findByPriority(String priority) {
        return trainingRequirementRepository.findByPriority(priority);
    }
    
    public List<TrainingRequirement> findByKeyword(String keyword) {
        return trainingRequirementRepository.findByKeyword(keyword);
    }
    
    public List<TrainingRequirement> findBySubmitDateRange(Date startDate, Date endDate) {
        return trainingRequirementRepository.findBySubmitDateRange(startDate, endDate);
    }
    
    public long countByStatus(String status) {
        return trainingRequirementRepository.countByStatus(status);
    }
    
    public long countByDepartmentIdAndStatus(Long departmentId, String status) {
        return trainingRequirementRepository.countByDepartmentIdAndStatus(departmentId, status);
    }
    
    public List<TrainingRequirement> findPendingRequirementsOrderedByPriority() {
        return trainingRequirementRepository.findPendingRequirementsOrderedByPriority();
    }
}