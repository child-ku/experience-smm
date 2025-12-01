package com.esmm.dao.impl;

import com.esmm.dao.PurchaseRequestDetailDao;
import com.esmm.entity.PurchaseRequestDetail;
import org.springframework.stereotype.Repository;

/**
 * 采购申请明细DAO实现类
 */
@Repository
public class PurchaseRequestDetailDaoImpl extends BaseDaoImpl<PurchaseRequestDetail, Long> implements PurchaseRequestDetailDao {
    
    @Override
    public java.util.List<PurchaseRequestDetail> findByPurchaseRequestId(Long purchaseRequestId) {
        String hql = "from PurchaseRequestDetail where purchaseRequest.id = ?";
        return findByHql(hql, purchaseRequestId);
    }
    
    @Override
    public java.util.List<PurchaseRequestDetail> findByChemicalId(Long chemicalId) {
        String hql = "from PurchaseRequestDetail where chemical.id = ?";
        return findByHql(hql, chemicalId);
    }
}