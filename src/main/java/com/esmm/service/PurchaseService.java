package com.esmm.service;

import com.esmm.entity.Purchase;

import java.util.Date;
import java.util.List;

public interface PurchaseService {
    
    // 根据ID查询采购记录
    Purchase findById(Integer id);
    
    // 根据采购单号查询采购记录
    Purchase findByPurchaseNo(String purchaseNo);
    
    // 查询所有采购记录
    List<Purchase> findAll();
    
    // 根据状态查询采购记录
    List<Purchase> findByStatus(String status);
    
    // 根据申请人查询采购记录
    List<Purchase> findByApplicant(String applicant);
    
    // 根据日期范围查询采购记录
    List<Purchase> findByDateRange(Date startDate, Date endDate);
    
    // 保存采购记录
    void save(Purchase purchase);
    
    // 更新采购记录
    void update(Purchase purchase);
    
    // 删除采购记录
    void delete(Integer id);
    
    // 分页查询采购记录
    List<Purchase> findByPage(int page, int pageSize);
    
    // 条件分页查询
    List<Purchase> findByCondition(String status, String applicant, Date startDate, Date endDate, int page, int pageSize);
    
    // 查询采购记录总数
    Long getTotalCount();
    
    // 条件查询总数
    Long getTotalCountByCondition(String status, String applicant, Date startDate, Date endDate);
    
    // 生成采购单号
    String generatePurchaseNo();
    
    // 审核采购申请
    void approve(Integer id, String reviewer, String reason);
    
    // 拒绝采购申请
    void reject(Integer id, String reviewer, String reason);
    
    // 完成采购
    void complete(Integer id);
    
    // 取消采购
    void cancel(Integer id, String reason);
    
    // 获取所有采购状态
    List<String> findAllStatus();
    
    // 获取待审核的采购记录
    List<Purchase> findPendingApprovals();
}
