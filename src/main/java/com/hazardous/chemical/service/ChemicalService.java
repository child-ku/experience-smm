package com.hazardous.chemical.service;

import com.hazardous.chemical.entity.Chemical;
import com.hazardous.chemical.repository.ChemicalRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ChemicalService {

    @Autowired
    private ChemicalRepository chemicalRepository;

    public List<Chemical> findAll() {
        return chemicalRepository.findAll();
    }

    public Chemical findById(Long id) {
        return chemicalRepository.findById(id).orElse(null);
    }

    public Chemical findByCasNumber(String casNumber) {
        return chemicalRepository.findByCasNumber(casNumber);
    }

    public Chemical save(Chemical chemical) {
        return chemicalRepository.save(chemical);
    }

    public void deleteById(Long id) {
        chemicalRepository.deleteById(id);
    }
}
