package com.esmm.dao;

import java.io.Serializable;
import java.util.List;

/**
 * 基础DAO接口
 */
public interface BaseDao<T, ID extends Serializable> {
    
    /**
     * 保存实体
     */
    void save(T entity);
    
    /**
     * 更新实体
     */
    void update(T entity);
    
    /**
     * 删除实体
     */
    void delete(ID id);
    
    /**
     * 根据ID查询实体
     */
    T getById(ID id);
    
    /**
     * 查询所有实体
     */
    List<T> findAll();
    
    /**
     * 根据条件查询实体列表
     */
    List<T> findByHql(String hql, Object... params);
    
    /**
     * 分页查询
     */
    List<T> findByPage(String hql, int page, int pageSize, Object... params);
    
    /**
     * 查询总数
     */
    Long getCount(String hql, Object... params);
    
    /**
     * 执行HQL语句
     */
    int executeHql(String hql, Object... params);
}