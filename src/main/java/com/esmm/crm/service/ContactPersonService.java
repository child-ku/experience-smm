package com.esmm.crm.service;

import com.esmm.crm.entity.ContactPerson;
import com.esmm.crm.entity.ContactPositionHistory;

import java.util.List;

public interface ContactPersonService {
    List<ContactPerson> findAll();
    ContactPerson findById(Long id);
    ContactPerson save(ContactPerson contactPerson);
    void deleteById(Long id);
    List<ContactPerson> findByCustomerId(Long customerId);
    List<ContactPerson> findUpcomingBirthdays();
    void recordPositionChange(Long contactId, String oldPosition, String newPosition, String changeReason, String operator);
}
