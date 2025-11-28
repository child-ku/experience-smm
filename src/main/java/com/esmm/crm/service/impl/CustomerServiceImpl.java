package com.esmm.crm.service.impl;

import com.esmm.crm.entity.Customer;
import com.esmm.crm.repository.CustomerRepository;
import com.esmm.crm.service.CustomerService;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CustomerServiceImpl implements CustomerService {

    @Autowired
    private CustomerRepository customerRepository;

    @Override
    public List<Customer> findAll() {
        return customerRepository.findAll();
    }

    @Override
    public Customer findById(Long id) {
        return customerRepository.findById(id).orElse(null);
    }

    @Override
    public Customer save(Customer customer) {
        // Calculate info complete rate before saving
        int completeRate = calculateInfoCompleteRate(customer);
        customer.setInfoCompleteRate(completeRate);
        return customerRepository.save(customer);
    }

    @Override
    public void deleteById(Long id) {
        customerRepository.deleteById(id);
    }

    @Override
    public List<Customer> findByCustomerNameContaining(String customerName) {
        return customerRepository.findByCustomerNameContaining(customerName);
    }

    @Override
    public List<Customer> findByLevel(String level) {
        return customerRepository.findByLevel(level);
    }

    @Override
    public List<Customer> findByIndustry(String industry) {
        return customerRepository.findByIndustry(industry);
    }

    @Override
    public List<Customer> findByProvince(String province) {
        return customerRepository.findByProvince(province);
    }

    @Override
    public List<Customer> findPotentialDuplicates(String customerName, String contactPhone, String email) {
        return customerRepository.findPotentialDuplicates(customerName, contactPhone, email);
    }

    @Override
    public int calculateInfoCompleteRate(Customer customer) {
        int totalFields = 15; // Total number of important fields
        int filledFields = 0;

        if (StringUtils.isNotBlank(customer.getCustomerName())) filledFields++;
        if (StringUtils.isNotBlank(customer.getCustomerType())) filledFields++;
        if (StringUtils.isNotBlank(customer.getIndustry())) filledFields++;
        if (StringUtils.isNotBlank(customer.getScale())) filledFields++;
        if (StringUtils.isNotBlank(customer.getLevel())) filledFields++;
        if (StringUtils.isNotBlank(customer.getContactPerson())) filledFields++;
        if (StringUtils.isNotBlank(customer.getContactPhone())) filledFields++;
        if (StringUtils.isNotBlank(customer.getEmail())) filledFields++;
        if (StringUtils.isNotBlank(customer.getWebsite())) filledFields++;
        if (StringUtils.isNotBlank(customer.getProvince())) filledFields++;
        if (StringUtils.isNotBlank(customer.getCity())) filledFields++;
        if (StringUtils.isNotBlank(customer.getAddress())) filledFields++;
        if (StringUtils.isNotBlank(customer.getZipCode())) filledFields++;
        if (StringUtils.isNotBlank(customer.getTaxNumber())) filledFields++;
        if (StringUtils.isNotBlank(customer.getBankInfo())) filledFields++;

        return (int) ((filledFields / (double) totalFields) * 100);
    }
}
