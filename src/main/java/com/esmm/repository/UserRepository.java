package com.esmm.repository;

import com.esmm.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * 用户数据访问接口
 */
@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    /**
     * 根据用户名查询用户
     */
    Optional<User> findByUsername(String username);

    /**
     * 根据用户类型查询用户
     */
    Iterable<User> findByUserType(User.UserType userType);

    /**
     * 根据用户状态查询用户
     */
    Iterable<User> findByStatus(User.UserStatus status);

    /**
     * 检查用户名是否存在
     */
    boolean existsByUsername(String username);
}