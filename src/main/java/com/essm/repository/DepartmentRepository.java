package com.essm.repository;

import com.essm.entity.Department;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DepartmentRepository extends JpaRepository<Department, Long> {
    
    Optional<Department> findByDeptCode(String deptCode);
    
    boolean existsByDeptCode(String deptCode);
    
    List<Department> findByParentId(Long parentId);
    
    @Query("SELECT d FROM Department d WHERE d.deptName LIKE %:keyword% OR d.deptCode LIKE %:keyword%")
    List<Department> findByKeyword(@Param("keyword") String keyword);
    
    @Query("SELECT d FROM Department d WHERE d.status = 'active' ORDER BY d.sortOrder")
    List<Department> findActiveDepartmentsOrderBySortOrder();
    
    @Query("SELECT COUNT(d) FROM Department d WHERE d.parentId = :parentId")
    long countByParentId(@Param("parentId") Long parentId);
}