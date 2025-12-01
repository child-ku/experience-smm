package com.esmm.dao.impl;

import com.esmm.dao.BaseDao;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.io.Serializable;
import java.util.List;

/**
 * 基础DAO实现类
 */
@Repository
public class BaseDaoImpl<T, ID extends Serializable> implements BaseDao<T, ID> {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Class<T> entityClass;
    
    @SuppressWarnings("unchecked")
    public BaseDaoImpl() {
        this.entityClass = (Class<T>) ((java.lang.reflect.ParameterizedType) getClass().getGenericSuperclass()).getActualTypeArguments()[0];
    }
    
    /**
     * 获取当前Session
     */
    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    @Override
    public void save(T entity) {
        getSession().save(entity);
    }
    
    @Override
    public void update(T entity) {
        getSession().update(entity);
    }
    
    @Override
    public void delete(ID id) {
        Object entity = getById(id);
        if (entity != null) {
            getSession().delete(entity);
        }
    }
    
    @Override
    @SuppressWarnings("unchecked")
    public T getById(ID id) {
        return (T) getSession().get(entityClass, id);
    }
    
    @Override
    @SuppressWarnings("unchecked")
    public List<T> findAll() {
        String hql = "from " + entityClass.getSimpleName();
        return getSession().createQuery(hql).list();
    }
    
    @Override
    @SuppressWarnings("unchecked")
    public List<T> findByHql(String hql, Object... params) {
        org.hibernate.Query query = getSession().createQuery(hql);
        for (int i = 0; i < params.length; i++) {
            query.setParameter(i, params[i]);
        }
        return query.list();
    }
    
    @Override
    @SuppressWarnings("unchecked")
    public List<T> findByPage(String hql, int page, int pageSize, Object... params) {
        org.hibernate.Query query = getSession().createQuery(hql);
        for (int i = 0; i < params.length; i++) {
            query.setParameter(i, params[i]);
        }
        query.setFirstResult((page - 1) * pageSize);
        query.setMaxResults(pageSize);
        return query.list();
    }
    
    @Override
    @SuppressWarnings("unchecked")
    public Long getCount(String hql, Object... params) {
        org.hibernate.Query query = getSession().createQuery(hql);
        for (int i = 0; i < params.length; i++) {
            query.setParameter(i, params[i]);
        }
        return (Long) query.uniqueResult();
    }
    
    @Override
    public int executeHql(String hql, Object... params) {
        org.hibernate.Query query = getSession().createQuery(hql);
        for (int i = 0; i < params.length; i++) {
            query.setParameter(i, params[i]);
        }
        return query.executeUpdate();
    }
}