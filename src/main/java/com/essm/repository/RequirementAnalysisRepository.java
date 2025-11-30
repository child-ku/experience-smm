package com.essm.repository;

import com.essm.entity.RequirementAnalysis;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;

@Repository
public interface RequirementAnalysisRepository extends JpaRepository<RequirementAnalysis, Long> {
    
    List<RequirementAnalysis> findByAnalystId(Long analystId);
    
    @Query("SELECT r FROM RequirementAnalysis r WHERE r.title LIKE %:keyword% OR r.keyFindings LIKE %:keyword%")
    List<RequirementAnalysis> findByKeyword(@Param("keyword") String keyword);
    
    @Query("SELECT r FROM RequirementAnalysis r WHERE r.createTime >= :startDate AND r.createTime <= :endDate")
    List<RequirementAnalysis> findByDateRange(@Param("startDate") Date startDate, @Param("endDate") Date endDate);
    
    @Query("SELECT r FROM RequirementAnalysis r ORDER BY r.createTime DESC")
    List<RequirementAnalysis> findLatestAnalyses();
}