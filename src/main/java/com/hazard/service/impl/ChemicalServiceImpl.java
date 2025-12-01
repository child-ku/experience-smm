package com.hazard.service.impl;

import com.hazard.entity.Chemical;
import com.hazard.repository.ChemicalRepository;
import com.hazard.service.ChemicalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ChemicalServiceImpl implements ChemicalService {

    @Autowired
    private ChemicalRepository chemicalRepository;

    @Override
    public List<Chemical> findAll() {
        return chemicalRepository.findAll();
    }

    @Override
    public Chemical findById(Long id) {
        return chemicalRepository.findById(id).orElse(null);
    }

    @Override
    public Chemical findByCasNumber(String casNumber) {
        return chemicalRepository.findByCasNumber(casNumber);
    }

    @Override
    public Chemical save(Chemical chemical) {
        return chemicalRepository.save(chemical);
    }

    @Override
    public void deleteById(Long id) {
        chemicalRepository.deleteById(id);
    }

}
