package com.buzzer.repository;

import com.buzzer.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    /**
     * 根据用户名查找用户
     * @param username 用户名
     * @return 用户对象
     */
    User findByUsername(String username);

    /**
     * 根据手机号查找用户
     * @param phone 手机号
     * @return 用户对象
     */
    User findByPhone(String phone);

}