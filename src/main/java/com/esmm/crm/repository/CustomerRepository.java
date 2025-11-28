package com.esmm.crm.repository;

import com.esmm.crm.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, Long> {
    List<Customer> findByCustomerNameContaining(String customerName);
    List<Customer> findByLevel(String level);
    List<Customer> findByIndustry(String industry);
    List<Customer> findByProvince(String province);
    
    @Query("SELECT c FROM Customer c WHERE c.customerName = :customerName OR c.contactPhone = :contactPhone OR c.email = :email")
    List<Customer> findPotentialDuplicates(@Param("customerName") String customerName, 
                                        @Param("contactPhone") String contactPhone, 
                                        @Param("email") String email);
}
