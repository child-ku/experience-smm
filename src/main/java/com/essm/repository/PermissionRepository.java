package com.essm.repository;

import com.essm.entity.Permission;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PermissionRepository extends JpaRepository<Permission, Long> {
    
    Optional<Permission> findByPermissionName(String permissionName);
    
    boolean existsByPermissionName(String permissionName);
    
    @Query("SELECT p FROM Permission p WHERE p.permissionName LIKE %:keyword% OR p.description LIKE %:keyword% OR p.resource LIKE %:keyword%")
    List<Permission> findByKeyword(@Param("keyword") String keyword);
    
    @Query("SELECT p FROM Permission p WHERE p.resource = :resource AND p.action = :action")
    List<Permission> findByResourceAndAction(@Param("resource") String resource, @Param("action") String action);
}