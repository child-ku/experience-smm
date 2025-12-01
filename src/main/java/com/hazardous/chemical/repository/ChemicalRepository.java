package com.hazardous.chemical.repository;

import com.hazardous.chemical.entity.Chemical;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ChemicalRepository extends JpaRepository<Chemical, Long> {

    Chemical findByCasNumber(String casNumber);
}
