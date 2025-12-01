package com.esmm.dao;

import com.esmm.entity.Purchase;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;

@Repository
public class PurchaseDao {

    @Autowired
    private SessionFactory sessionFactory;

    // 根据ID查询采购记录
    public Purchase findById(Integer id) {
        return sessionFactory.getCurrentSession().get(Purchase.class, id);
    }

    // 根据采购单号查询采购记录
    public Purchase findByPurchaseNo(String purchaseNo) {
        String hql = "from Purchase where purchaseNo = :purchaseNo";
        return sessionFactory.getCurrentSession()
                .createQuery(hql, Purchase.class)
                .setParameter("purchaseNo", purchaseNo)
                .uniqueResult();
    }

    // 查询所有采购记录
    @SuppressWarnings("unchecked")
    public List<Purchase> findAll() {
        String hql = "from Purchase order by createTime desc";
        return sessionFactory.getCurrentSession().createQuery(hql).list();
    }

    // 根据状态查询采购记录
    @SuppressWarnings("unchecked")
    public List<Purchase> findByStatus(String status) {
        String hql = "from Purchase where status = :status order by createTime desc";
        return sessionFactory.getCurrentSession()
                .createQuery(hql)
                .setParameter("status", status)
                .list();
    }

    // 根据申请人查询采购记录
    @SuppressWarnings("unchecked")
    public List<Purchase> findByApplicant(String applicant) {
        String hql = "from Purchase where applicant = :applicant order by createTime desc";
        return sessionFactory.getCurrentSession()
                .createQuery(hql)
                .setParameter("applicant", applicant)
                .list();
    }

    // 根据日期范围查询采购记录
    @SuppressWarnings("unchecked")
    public List<Purchase> findByDateRange(Date startDate, Date endDate) {
        String hql = "from Purchase where purchaseDate between :startDate and :endDate order by purchaseDate desc";
        return sessionFactory.getCurrentSession()
                .createQuery(hql)
                .setParameter("startDate", startDate)
                .setParameter("endDate", endDate)
                .list();
    }

    // 保存采购记录
    public void save(Purchase purchase) {
        sessionFactory.getCurrentSession().save(purchase);
    }

    // 更新采购记录
    public void update(Purchase purchase) {
        sessionFactory.getCurrentSession().update(purchase);
    }

    // 删除采购记录
    public void delete(Integer id) {
        Purchase purchase = sessionFactory.getCurrentSession().load(Purchase.class, id);
        if (purchase != null) {
            sessionFactory.getCurrentSession().delete(purchase);
        }
    }

    // 分页查询采购记录
    @SuppressWarnings("unchecked")
    public List<Purchase> findByPage(int page, int pageSize) {
        String hql = "from Purchase order by createTime desc";
        return sessionFactory.getCurrentSession()
                .createQuery(hql)
                .setFirstResult((page - 1) * pageSize)
                .setMaxResults(pageSize)
                .list();
    }

    // 条件分页查询
    @SuppressWarnings("unchecked")
    public List<Purchase> findByCondition(String status, String applicant, Date startDate, Date endDate, int page, int pageSize) {
        StringBuilder hql = new StringBuilder("from Purchase where 1=1");
        
        if (status != null && !status.isEmpty()) {
            hql.append(" and status = :status");
        }
        if (applicant != null && !applicant.isEmpty()) {
            hql.append(" and applicant = :applicant");
        }
        if (startDate != null) {
            hql.append(" and purchaseDate >= :startDate");
        }
        if (endDate != null) {
            hql.append(" and purchaseDate <= :endDate");
        }
        
        hql.append(" order by createTime desc");
        
        org.hibernate.query.Query query = sessionFactory.getCurrentSession().createQuery(hql.toString());
        
        if (status != null && !status.isEmpty()) {
            query.setParameter("status", status);
        }
        if (applicant != null && !applicant.isEmpty()) {
            query.setParameter("applicant", applicant);
        }
        if (startDate != null) {
            query.setParameter("startDate", startDate);
        }
        if (endDate != null) {
            query.setParameter("endDate", endDate);
        }
        
        return query.setFirstResult((page - 1) * pageSize)
                   .setMaxResults(pageSize)
                   .list();
    }

    // 查询采购记录总数
    public Long getTotalCount() {
        String hql = "select count(*) from Purchase";
        return (Long) sessionFactory.getCurrentSession().createQuery(hql).uniqueResult();
    }

    // 条件查询总数
    public Long getTotalCountByCondition(String status, String applicant, Date startDate, Date endDate) {
        StringBuilder hql = new StringBuilder("select count(*) from Purchase where 1=1");
        
        if (status != null && !status.isEmpty()) {
            hql.append(" and status = :status");
        }
        if (applicant != null && !applicant.isEmpty()) {
            hql.append(" and applicant = :applicant");
        }
        if (startDate != null) {
            hql.append(" and purchaseDate >= :startDate");
        }
        if (endDate != null) {
            hql.append(" and purchaseDate <= :endDate");
        }
        
        org.hibernate.query.Query query = sessionFactory.getCurrentSession().createQuery(hql.toString());
        
        if (status != null && !status.isEmpty()) {
            query.setParameter("status", status);
        }
        if (applicant != null && !applicant.isEmpty()) {
            query.setParameter("applicant", applicant);
        }
        if (startDate != null) {
            query.setParameter("startDate", startDate);
        }
        if (endDate != null) {
            query.setParameter("endDate", endDate);
        }
        
        return (Long) query.uniqueResult();
    }
}
