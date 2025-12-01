package com.esmm.repository;

import com.esmm.entity.AncientBook;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AncientBookRepository extends JpaRepository<AncientBook, Long> {
}
