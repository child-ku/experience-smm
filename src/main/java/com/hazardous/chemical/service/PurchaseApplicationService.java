package com.hazardous.chemical.service;

import com.hazardous.chemical.entity.PurchaseApplication;
import com.hazardous.chemical.repository.PurchaseApplicationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PurchaseApplicationService {

    @Autowired
    private PurchaseApplicationRepository purchaseApplicationRepository;

    public List<PurchaseApplication> findAll() {
        return purchaseApplicationRepository.findAll();
    }

    public PurchaseApplication findById(Long id) {
        return purchaseApplicationRepository.findById(id).orElse(null);
    }

    public PurchaseApplication save(PurchaseApplication purchaseApplication) {
        return purchaseApplicationRepository.save(purchaseApplication);
    }

    public void deleteById(Long id) {
        purchaseApplicationRepository.deleteById(id);
    }
}
