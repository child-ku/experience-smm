package com.hazard.service;

import com.hazard.entity.Chemical;

import java.util.List;

public interface ChemicalService {

    List<Chemical> findAll();

    Chemical findById(Long id);

    Chemical findByCasNumber(String casNumber);

    Chemical save(Chemical chemical);

    void deleteById(Long id);

}
