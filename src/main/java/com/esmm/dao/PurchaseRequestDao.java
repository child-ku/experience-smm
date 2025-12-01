package com.esmm.dao;

import com.esmm.entity.PurchaseRequest;

/**
 * 采购申请DAO接口
 */
public interface PurchaseRequestDao extends BaseDao<PurchaseRequest, Long> {
    
    /**
     * 根据申请单号查询采购申请
     */
    PurchaseRequest findByRequestCode(String requestCode);
    
    /**
     * 根据申请人ID查询采购申请列表
     */
    java.util.List<PurchaseRequest> findByApplicantId(Long applicantId);
    
    /**
     * 根据状态查询采购申请列表
     */
    java.util.List<PurchaseRequest> findByStatus(Integer status);
    
    /**
     * 根据一级审批人ID查询待审批的采购申请
     */
    java.util.List<PurchaseRequest> findByFirstApproverIdAndStatus(Long firstApproverId, Integer status);
    
    /**
     * 根据二级审批人ID查询待审批的采购申请
     */
    java.util.List<PurchaseRequest> findBySecondApproverIdAndStatus(Long secondApproverId, Integer status);
}