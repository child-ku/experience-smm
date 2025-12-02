package com.buzzer.repository;

import com.buzzer.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, Long> {

    /**
     * 根据手机号查找客户
     * @param phone 手机号
     * @return 客户对象
     */
    Customer findByPhone(String phone);

    /**
     * 根据姓名模糊查找客户
     * @param name 客户姓名
     * @return 客户列表
     */
    List<Customer> findByNameContaining(String name);

    /**
     * 根据姓名和手机号模糊查找客户
     * @param name 客户姓名
     * @param phone 客户手机号
     * @return 客户列表
     */
    @Query("SELECT c FROM Customer c WHERE c.name LIKE %:name% AND c.phone LIKE %:phone%")
    List<Customer> findByNameAndPhone(@Param("name") String name, @Param("phone") String phone);

    /**
     * 查找启用状态的客户
     * @return 客户列表
     */
    List<Customer> findByStatus(Integer status);

}