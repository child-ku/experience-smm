package com.essm.service.impl;

import com.essm.entity.AssetApply;
import com.essm.mapper.AssetApplyMapper;
import com.essm.service.AssetApplyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AssetApplyServiceImpl implements AssetApplyService {

    @Autowired
    private AssetApplyMapper assetApplyMapper;

    @Override
    public AssetApply findById(Integer id) {
        return assetApplyMapper.findById(id);
    }

    @Override
    public List<AssetApply> findAll() {
        return assetApplyMapper.findAll();
    }

    @Override
    public List<AssetApply> findByApplicantId(Integer applicantId) {
        return assetApplyMapper.findByApplicantId(applicantId);
    }

    @Override
    public List<AssetApply> findByApproverDepartment(String department) {
        return assetApplyMapper.findByApproverDepartment(department);
    }

    @Override
    public List<AssetApply> findByCondition(String assetName, String applicantName, String approveStatus) {
        return assetApplyMapper.findByCondition(assetName, applicantName, approveStatus);
    }

    @Override
    public void save(AssetApply assetApply) {
        assetApplyMapper.insert(assetApply);
    }

    @Override
    public void update(AssetApply assetApply) {
        assetApplyMapper.update(assetApply);
    }

    @Override
    public void delete(Integer id) {
        assetApplyMapper.delete(id);
    }
}
