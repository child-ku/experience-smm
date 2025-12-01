package com.esmm.service.impl;

import com.esmm.entity.AncientBook;
import com.esmm.repository.AncientBookRepository;
import com.esmm.service.AncientBookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class AncientBookServiceImpl implements AncientBookService {

    @Autowired
    private AncientBookRepository ancientBookRepository;

    @Override
    public List<AncientBook> findAll() {
        return ancientBookRepository.findAll();
    }

    @Override
    public AncientBook findById(Long id) {
        return ancientBookRepository.findById(id).orElse(null);
    }

    @Override
    public AncientBook save(AncientBook ancientBook) {
        ancientBook.setUpdateTime(new Date());
        return ancientBookRepository.save(ancientBook);
    }

    @Override
    public void deleteById(Long id) {
        ancientBookRepository.deleteById(id);
    }
}
