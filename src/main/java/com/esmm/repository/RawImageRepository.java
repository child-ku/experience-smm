package com.esmm.repository;

import com.esmm.entity.RawImage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RawImageRepository extends JpaRepository<RawImage, Long> {
}
