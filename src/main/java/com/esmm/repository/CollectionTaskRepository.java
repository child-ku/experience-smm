package com.esmm.repository;

import com.esmm.entity.CollectionTask;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CollectionTaskRepository extends JpaRepository<CollectionTask, Long> {
}
