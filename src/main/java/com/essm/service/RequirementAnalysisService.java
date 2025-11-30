package com.essm.service;

import com.essm.entity.RequirementAnalysis;
import com.essm.repository.RequirementAnalysisRepository;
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
public class RequirementAnalysisService {
    
    @Autowired
    private RequirementAnalysisRepository requirementAnalysisRepository;
    
    public RequirementAnalysis save(RequirementAnalysis analysis) {
        return requirementAnalysisRepository.save(analysis);
    }
    
    public Optional<RequirementAnalysis> findById(Long id) {
        return requirementAnalysisRepository.findById(id);
    }
    
    public List<RequirementAnalysis> findAll() {
        return requirementAnalysisRepository.findAll();
    }
    
    public Page<RequirementAnalysis> findAll(Pageable pageable) {
        return requirementAnalysisRepository.findAll(pageable);
    }
    
    public void deleteById(Long id) {
        requirementAnalysisRepository.deleteById(id);
    }
    
    public List<RequirementAnalysis> findByAnalystId(Long analystId) {
        return requirementAnalysisRepository.findByAnalystId(analystId);
    }
    
    public List<RequirementAnalysis> findByKeyword(String keyword) {
        return requirementAnalysisRepository.findByKeyword(keyword);
    }
    
    public List<RequirementAnalysis> findByDateRange(Date startDate, Date endDate) {
        return requirementAnalysisRepository.findByDateRange(startDate, endDate);
    }
    
    public List<RequirementAnalysis> findLatestAnalyses() {
        return requirementAnalysisRepository.findLatestAnalyses();
    }
}