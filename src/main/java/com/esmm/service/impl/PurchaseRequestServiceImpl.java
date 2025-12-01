package com.esmm.service.impl;

import com.esmm.dao.PurchaseRequestDao;
import com.esmm.entity.PurchaseRequest;
import com.esmm.service.PurchaseRequestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

/**
 * 采购申请Service实现类
 */
@Service
@Transactional
public class PurchaseRequestServiceImpl implements PurchaseRequestService {
    
    @Autowired
    private PurchaseRequestDao purchaseRequestDao;
    
    @Override
    public void save(PurchaseRequest purchaseRequest) {
        purchaseRequest.setCreateTime(new Date());
        purchaseRequest.setStatus(1); // 初始状态为待审批
        purchaseRequestDao.save(purchaseRequest);
    }
    
    @Override
    public void update(PurchaseRequest purchaseRequest) {
        purchaseRequestDao.update(purchaseRequest);
    }
    
    @Override
    public void delete(Long id) {
        purchaseRequestDao.delete(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public PurchaseRequest findById(Long id) {
        return purchaseRequestDao.findById(id);
    }
    
    @Override
    @Transactional(readOnly = true)
    public PurchaseRequest findByRequestCode(String requestCode) {
        return purchaseRequestDao.findByRequestCode(requestCode);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<PurchaseRequest> findByApplicantId(Long applicantId) {
        return purchaseRequestDao.findByApplicantId(applicantId);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<PurchaseRequest> findByStatus(Integer status) {
        return purchaseRequestDao.findByStatus(status);
    }
    
    @Override
    public void firstApprove(Long id, Integer approveResult, String comment) {
        PurchaseRequest request = purchaseRequestDao.findById(id);
        if (request != null) {
            request.setFirstApproveTime(new Date());
            request.setFirstApproveComment(comment);
            if (approveResult == 1) { // 一级审批通过
                request.setStatus(2); // 待二级审批
            } else { // 一级审批拒绝
                request.setStatus(4); // 审批拒绝
            }
            purchaseRequestDao.update(request);
        }
    }
    
    @Override
    public void secondApprove(Long id, Integer approveResult, String comment) {
        PurchaseRequest request = purchaseRequestDao.findById(id);
        if (request != null) {
            request.setSecondApproveTime(new Date());
            request.setSecondApproveComment(comment);
            if (approveResult == 1) { // 二级审批通过
                request.setStatus(3); // 审批通过
            } else { // 二级审批拒绝
                request.setStatus(4); // 审批拒绝
            }
            purchaseRequestDao.update(request);
        }
    }
}