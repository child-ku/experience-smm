package com.esmm.dao;

import com.esmm.entity.PurchaseRequestDetail;

/**
 * 采购申请明细DAO接口
 */
public interface PurchaseRequestDetailDao extends BaseDao<PurchaseRequestDetail, Long> {
    
    /**
     * 根据采购申请ID查询明细列表
     */
    java.util.List<PurchaseRequestDetail> findByPurchaseRequestId(Long purchaseRequestId);
    
    /**
     * 根据危化品ID查询相关的采购申请明细
     */
    java.util.List<PurchaseRequestDetail> findByChemicalId(Long chemicalId);
}