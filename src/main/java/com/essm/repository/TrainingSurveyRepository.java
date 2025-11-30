package com.essm.repository;

import com.essm.entity.TrainingSurvey;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;

@Repository
public interface TrainingSurveyRepository extends JpaRepository<TrainingSurvey, Long> {
    
    List<TrainingSurvey> findByCreatorId(Long creatorId);
    
    List<TrainingSurvey> findByStatus(String status);
    
    @Query("SELECT t FROM TrainingSurvey t WHERE t.title LIKE %:keyword% OR t.description LIKE %:keyword%")
    List<TrainingSurvey> findByKeyword(@Param("keyword") String keyword);
    
    @Query("SELECT t FROM TrainingSurvey t WHERE t.startTime <= :currentTime AND t.endTime >= :currentTime")
    List<TrainingSurvey> findActiveSurveys(@Param("currentTime") Date currentTime);
    
    @Query("SELECT t FROM TrainingSurvey t WHERE t.startTime >= :startDate AND t.endTime <= :endDate")
    List<TrainingSurvey> findByDateRange(@Param("startDate") Date startDate, @Param("endDate") Date endDate);
    
    @Query("SELECT COUNT(t) FROM TrainingSurvey t WHERE t.status = 'active'")
    long countActiveSurveys();
}