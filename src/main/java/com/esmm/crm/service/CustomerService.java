package com.esmm.crm.service;

import com.esmm.crm.entity.Customer;

import java.util.List;

public interface CustomerService {
    List<Customer> findAll();
    Customer findById(Long id);
    Customer save(Customer customer);
    void deleteById(Long id);
    List<Customer> findByCustomerNameContaining(String customerName);
    List<Customer> findByLevel(String level);
    List<Customer> findByIndustry(String industry);
    List<Customer> findByProvince(String province);
    List<Customer> findPotentialDuplicates(String customerName, String contactPhone, String email);
    int calculateInfoCompleteRate(Customer customer);
}
