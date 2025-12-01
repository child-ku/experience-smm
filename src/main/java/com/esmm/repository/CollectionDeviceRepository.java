package com.esmm.repository;

import com.esmm.entity.CollectionDevice;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CollectionDeviceRepository extends JpaRepository<CollectionDevice, Long> {
}
