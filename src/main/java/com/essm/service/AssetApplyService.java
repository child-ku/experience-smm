package com.essm.service;

import com.essm.entity.AssetApply;

import java.util.List;

public interface AssetApplyService {
    AssetApply findById(Integer id);
    List<AssetApply> findAll();
    List<AssetApply> findByApplicantId(Integer applicantId);
    List<AssetApply> findByApproverDepartment(String department);
    List<AssetApply> findByCondition(String assetName, String applicantName, String approveStatus);
    void save(AssetApply assetApply);
    void update(AssetApply assetApply);
    void delete(Integer id);
}
