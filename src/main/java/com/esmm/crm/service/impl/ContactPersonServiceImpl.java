package com.esmm.crm.service.impl;

import com.esmm.crm.entity.ContactPerson;
import com.esmm.crm.entity.ContactPositionHistory;
import com.esmm.crm.repository.ContactPersonRepository;
import com.esmm.crm.repository.ContactPositionHistoryRepository;
import com.esmm.crm.service.ContactPersonService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class ContactPersonServiceImpl implements ContactPersonService {

    @Autowired
    private ContactPersonRepository contactPersonRepository;

    @Autowired
    private ContactPositionHistoryRepository positionHistoryRepository;

    @Override
    public List<ContactPerson> findAll() {
        return contactPersonRepository.findAll();
    }

    @Override
    public ContactPerson findById(Long id) {
        return contactPersonRepository.findById(id).orElse(null);
    }

    @Override
    public ContactPerson save(ContactPerson contactPerson) {
        return contactPersonRepository.save(contactPerson);
    }

    @Override
    public void deleteById(Long id) {
        contactPersonRepository.deleteById(id);
    }

    @Override
    public List<ContactPerson> findByCustomerId(Long customerId) {
        return contactPersonRepository.findByCustomerId(customerId);
    }

    @Override
    public List<ContactPerson> findUpcomingBirthdays() {
        return contactPersonRepository.findUpcomingBirthdays();
    }

    @Override
    public void recordPositionChange(Long contactId, String oldPosition, String newPosition, String changeReason, String operator) {
        ContactPositionHistory history = new ContactPositionHistory();
        history.setContactId(contactId);
        history.setOldPosition(oldPosition);
        history.setNewPosition(newPosition);
        history.setChangeReason(changeReason);
        history.setOperator(operator);
        history.setChangeTime(new Date());
        positionHistoryRepository.save(history);
    }
}
