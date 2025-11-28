package com.esmm.crm.repository;

import com.esmm.crm.entity.ContactPerson;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ContactPersonRepository extends JpaRepository<ContactPerson, Long> {
    List<ContactPerson> findByCustomerId(Long customerId);
    
    @Query("SELECT cp FROM ContactPerson cp WHERE MONTH(cp.birthday) = MONTH(CURRENT_DATE) AND DAY(cp.birthday) >= DAY(CURRENT_DATE) AND DAY(cp.birthday) <= DAY(CURRENT_DATE) + 7")
    List<ContactPerson> findUpcomingBirthdays();
}
