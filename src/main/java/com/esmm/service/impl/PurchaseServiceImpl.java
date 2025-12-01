package com.esmm.service.impl;

import com.esmm.dao.PurchaseDao;
import com.esmm.entity.Purchase;
import com.esmm.service.PurchaseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.util.*;

@Service("purchaseService")
@Transactional
public class PurchaseServiceImpl implements PurchaseService {

    @Autowired
    private PurchaseDao purchaseDao;

    @Override
    public Purchase findById(Integer id) {
        return purchaseDao.findById(id);
    }

    @Override
    public Purchase findByPurchaseNo(String purchaseNo) {
        return purchaseDao.findByPurchaseNo(purchaseNo);
    }

    @Override
    public List<Purchase> findAll() {
        return purchaseDao.findAll();
    }

    @Override
    public List<Purchase> findByStatus(String status) {
        return purchaseDao.findByStatus(status);
    }

    @Override
    public List<Purchase> findByApplicant(String applicant) {
        return purchaseDao.findByApplicant(applicant);
    }

    @Override
    public List<Purchase> findByDateRange(Date startDate, Date endDate) {
        return purchaseDao.findByDateRange(startDate, endDate);
    }

    @Override
    public void save(Purchase purchase) {
        // 生成采购单号
        String purchaseNo = generatePurchaseNo();
        purchase.setPurchaseNo(purchaseNo);
        purchase.setStatus("pending"); // 初始状态为待审核
        purchase.setCreateTime(new Date());
        purchase.setUpdateTime(new Date());
        purchaseDao.save(purchase);
    }

    @Override
    public void update(Purchase purchase) {
        Purchase existingPurchase = purchaseDao.findById(purchase.getId());
        if (existingPurchase != null) {
            // 保留不可编辑的字段
            purchase.setPurchaseNo(existingPurchase.getPurchaseNo());
            purchase.setCreateTime(existingPurchase.getCreateTime());
            purchase.setUpdateTime(new Date());
            purchaseDao.update(purchase);
        }
    }

    @Override
    public void delete(Integer id) {
        purchaseDao.delete(id);
    }

    @Override
    public List<Purchase> findByPage(int page, int pageSize) {
        return purchaseDao.findByPage(page, pageSize);
    }

    @Override
    public List<Purchase> findByCondition(String status, String applicant, Date startDate, Date endDate, int page, int pageSize) {
        return purchaseDao.findByCondition(status, applicant, startDate, endDate, page, pageSize);
    }

    @Override
    public Long getTotalCount() {
        return purchaseDao.getTotalCount();
    }

    @Override
    public Long getTotalCountByCondition(String status, String applicant, Date startDate, Date endDate) {
        return purchaseDao.getTotalCountByCondition(status, applicant, startDate, endDate);
    }

    @Override
    public String generatePurchaseNo() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
        String dateStr = sdf.format(new Date());
        String prefix = "PUR-" + dateStr + "-";
        
        // 生成随机数，确保唯一性
        Random random = new Random();
        int randomNum = 1000 + random.nextInt(9000); // 4位随机数
        
        // 检查是否存在，如果存在则重新生成
        String purchaseNo = prefix + randomNum;
        while (findByPurchaseNo(purchaseNo) != null) {
            randomNum = 1000 + random.nextInt(9000);
            purchaseNo = prefix + randomNum;
        }
        
        return purchaseNo;
    }

    @Override
    public void approve(Integer id, String reviewer, String reason) {
        Purchase purchase = purchaseDao.findById(id);
        if (purchase != null && "pending".equals(purchase.getStatus())) {
            purchase.setStatus("approved");
            purchase.setReviewer(reviewer);
            purchase.setReviewTime(new Date());
            purchase.setReason(reason);
            purchase.setUpdateTime(new Date());
            purchaseDao.update(purchase);
        }
    }

    @Override
    public void reject(Integer id, String reviewer, String reason) {
        Purchase purchase = purchaseDao.findById(id);
        if (purchase != null && "pending".equals(purchase.getStatus())) {
            purchase.setStatus("rejected");
            purchase.setReviewer(reviewer);
            purchase.setReviewTime(new Date());
            purchase.setReason(reason);
            purchase.setUpdateTime(new Date());
            purchaseDao.update(purchase);
        }
    }

    @Override
    public void complete(Integer id) {
        Purchase purchase = purchaseDao.findById(id);
        if (purchase != null && "approved".equals(purchase.getStatus())) {
            purchase.setStatus("completed");
            purchase.setActualArrivalDate(new Date());
            purchase.setUpdateTime(new Date());
            purchaseDao.update(purchase);
        }
    }

    @Override
    public void cancel(Integer id, String reason) {
        Purchase purchase = purchaseDao.findById(id);
        if (purchase != null && ("pending".equals(purchase.getStatus()) || "approved".equals(purchase.getStatus()))) {
            purchase.setStatus("canceled");
            purchase.setReason(reason);
            purchase.setUpdateTime(new Date());
            purchaseDao.update(purchase);
        }
    }

    @Override
    public List<String> findAllStatus() {
        List<String> statusList = new ArrayList<>();
        statusList.add("pending");
        statusList.add("approved");
        statusList.add("rejected");
        statusList.add("completed");
        statusList.add("canceled");
        return statusList;
    }

    @Override
    public List<Purchase> findPendingApprovals() {
        return purchaseDao.findByStatus("pending");
    }
}
