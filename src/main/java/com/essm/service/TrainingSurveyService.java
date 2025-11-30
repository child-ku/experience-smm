package com.essm.service;

import com.essm.entity.TrainingSurvey;
import com.essm.repository.TrainingSurveyRepository;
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
public class TrainingSurveyService {
    
    @Autowired
    private TrainingSurveyRepository trainingSurveyRepository;
    
    public TrainingSurvey save(TrainingSurvey survey) {
        return trainingSurveyRepository.save(survey);
    }
    
    public Optional<TrainingSurvey> findById(Long id) {
        return trainingSurveyRepository.findById(id);
    }
    
    public List<TrainingSurvey> findAll() {
        return trainingSurveyRepository.findAll();
    }
    
    public Page<TrainingSurvey> findAll(Pageable pageable) {
        return trainingSurveyRepository.findAll(pageable);
    }
    
    public void deleteById(Long id) {
        trainingSurveyRepository.deleteById(id);
    }
    
    public List<TrainingSurvey> findByCreatorId(Long creatorId) {
        return trainingSurveyRepository.findByCreatorId(creatorId);
    }
    
    public List<TrainingSurvey> findByStatus(String status) {
        return trainingSurveyRepository.findByStatus(status);
    }
    
    public List<TrainingSurvey> findByKeyword(String keyword) {
        return trainingSurveyRepository.findByKeyword(keyword);
    }
    
    public List<TrainingSurvey> findActiveSurveys() {
        return trainingSurveyRepository.findActiveSurveys(new Date());
    }
    
    public List<TrainingSurvey> findByDateRange(Date startDate, Date endDate) {
        return trainingSurveyRepository.findByDateRange(startDate, endDate);
    }
    
    public long countActiveSurveys() {
        return trainingSurveyRepository.countActiveSurveys();
    }
}