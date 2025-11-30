package com.essm.repository;

import com.essm.entity.TrainingRequirement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;

@Repository
public interface TrainingRequirementRepository extends JpaRepository<TrainingRequirement, Long> {
    
    List<TrainingRequirement> findByProposerId(Long proposerId);
    
    List<TrainingRequirement> findByDepartmentId(Long departmentId);
    
    List<TrainingRequirement> findByStatus(String status);
    
    List<TrainingRequirement> findByTrainingType(String trainingType);
    
    List<TrainingRequirement> findByPriority(String priority);
    
    @Query("SELECT t FROM TrainingRequirement t WHERE t.title LIKE %:keyword% OR t.description LIKE %:keyword%")
    List<TrainingRequirement> findByKeyword(@Param("keyword") String keyword);
    
    @Query("SELECT t FROM TrainingRequirement t WHERE t.submitTime >= :startDate AND t.submitTime <= :endDate")
    List<TrainingRequirement> findBySubmitDateRange(@Param("startDate") Date startDate, @Param("endDate") Date endDate);
    
    @Query("SELECT COUNT(t) FROM TrainingRequirement t WHERE t.status = :status")
    long countByStatus(@Param("status") String status);
    
    @Query("SELECT COUNT(t) FROM TrainingRequirement t WHERE t.departmentId = :departmentId AND t.status = :status")
    long countByDepartmentIdAndStatus(@Param("departmentId") Long departmentId, @Param("status") String status);
    
    @Query("SELECT t FROM TrainingRequirement t WHERE t.status = 'pending' ORDER BY t.priority DESC, t.submitTime ASC")
    List<TrainingRequirement> findPendingRequirementsOrderedByPriority();
}