package com.esmm.dao.impl;

import com.esmm.dao.UserDao;
import com.esmm.entity.User;
import org.springframework.stereotype.Repository;

/**
 * 用户DAO实现类
 */
@Repository
public class UserDaoImpl extends BaseDaoImpl<User, Long> implements UserDao {
    
    @Override
    public User findByUsername(String username) {
        String hql = "from User where username = ? and status = 1";
        java.util.List<User> list = findByHql(hql, username);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public java.util.List<User> findByDepartment(String department) {
        String hql = "from User where department = ? and status = 1";
        return findByHql(hql, department);
    }
    
    @Override
    public boolean existsByUsername(String username) {
        String hql = "select count(*) from User where username = ?";
        Long count = getCount(hql, username);
        return count > 0;
    }
}