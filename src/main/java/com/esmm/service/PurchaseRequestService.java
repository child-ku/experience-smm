package com.esmm.service;

import com.esmm.entity.PurchaseRequest;

import java.util.List;

/**
 * 采购申请Service接口
 */
public interface PurchaseRequestService {
    
    /**
     * 保存采购申请
     */
    void save(PurchaseRequest purchaseRequest);
    
    /**
     * 更新采购申请
     */
    void update(PurchaseRequest purchaseRequest);
    
    /**
     * 删除采购申请
     */
    void delete(Long id);
    
    /**
     * 根据ID查询采购申请
     */
    PurchaseRequest findById(Long id);
    
    /**
     * 根据申请单号查询采购申请
     */
    PurchaseRequest findByRequestCode(String requestCode);
    
    /**
     * 根据申请人ID查询采购申请列表
     */
    List<PurchaseRequest> findByApplicantId(Long applicantId);
    
    /**
     * 根据状态查询采购申请列表
     */
    List<PurchaseRequest> findByStatus(Integer status);
    
    /**
     * 一级审批
     */
    void firstApprove(Long id, Integer approveResult, String comment);
    
    /**
     * 二级审批
     */
    void secondApprove(Long id, Integer approveResult, String comment);
}