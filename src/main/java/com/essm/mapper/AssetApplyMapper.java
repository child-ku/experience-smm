package com.essm.mapper;

import com.essm.entity.AssetApply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface AssetApplyMapper {
    AssetApply findById(Integer id);
    List<AssetApply> findAll();
    List<AssetApply> findByApplicantId(Integer applicantId);
    List<AssetApply> findByApproverDepartment(@Param("department") String department);
    List<AssetApply> findByCondition(@Param("assetName") String assetName,
                                     @Param("applicantName") String applicantName,
                                     @Param("approveStatus") String approveStatus);
    void insert(AssetApply assetApply);
    void update(AssetApply assetApply);
    void delete(Integer id);
}
