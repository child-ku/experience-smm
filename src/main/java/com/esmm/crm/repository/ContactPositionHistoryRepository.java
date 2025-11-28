package com.esmm.crm.repository;

import com.esmm.crm.entity.ContactPositionHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ContactPositionHistoryRepository extends JpaRepository<ContactPositionHistory, Long> {
    List<ContactPositionHistory> findByContactId(Long contactId);
}
