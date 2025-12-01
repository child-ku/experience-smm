package com.esmm.dao.impl;

import com.esmm.dao.PurchaseRequestDao;
import com.esmm.entity.PurchaseRequest;
import org.springframework.stereotype.Repository;

/**
 * 采购申请DAO实现类
 */
@Repository
public class PurchaseRequestDaoImpl extends BaseDaoImpl<PurchaseRequest, Long> implements PurchaseRequestDao {
    
    @Override
    public PurchaseRequest findByRequestCode(String requestCode) {
        String hql = "from PurchaseRequest where requestCode = ?";
        java.util.List<PurchaseRequest> list = findByHql(hql, requestCode);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<PurchaseRequest> findByApplicantId(Long applicantId) {
        String hql = "from PurchaseRequest where applicant.id = ? order by createTime desc";
        return findByHql(hql, applicantId);
    }
    
    @Override
    public java.util.List<PurchaseRequest> findByStatus(Integer status) {
        String hql = "from PurchaseRequest where status = ? order by createTime desc";
        return findByHql(hql, status);
    }
    
    @Override
    public java.util.List<PurchaseRequest> findByFirstApproverIdAndStatus(Long firstApproverId, Integer status) {
        String hql = "from PurchaseRequest where firstApprover.id = ? and status = ? order by createTime desc";
        return findByHql(hql, firstApproverId, status);
    }
    
    @Override
    public java.util.List<PurchaseRequest> findBySecondApproverIdAndStatus(Long secondApproverId, Integer status) {
        String hql = "from PurchaseRequest where secondApprover.id = ? and status = ? order by createTime desc";
        return findByHql(hql, secondApproverId, status);
    }
}