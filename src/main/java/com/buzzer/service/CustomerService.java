package com.buzzer.service;

import com.buzzer.entity.Customer;
import java.util.List;

public interface CustomerService {

    /**
     * 根据ID查找客户
     * @param id 客户ID
     * @return 客户对象
     */
    Customer findById(Long id);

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
    List<Customer> findByNameAndPhone(String name, String phone);

    /**
     * 保存客户
     * @param customer 客户对象
     * @return 保存后的客户对象
     */
    Customer save(Customer customer);

    /**
     * 删除客户
     * @param id 客户ID
     */
    void deleteById(Long id);

    /**
     * 查询所有客户
     * @return 客户列表
     */
    List<Customer> findAll();

    /**
     * 查找启用状态的客户
     * @return 客户列表
     */
    List<Customer> findByStatus(Integer status);

}