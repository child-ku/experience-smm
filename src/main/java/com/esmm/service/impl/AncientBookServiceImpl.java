package com.esmm.service.impl;

import com.esmm.entity.AncientBook;
import com.esmm.repository.AncientBookRepository;
import com.esmm.service.AncientBookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class AncientBookServiceImpl implements AncientBookService {
    @Autowired
    private AncientBookRepository ancientBookRepository;

    @Override
    public List<AncientBook> findAll() {
        return ancientBookRepository.findAll();
    }

    @Override
    public Optional<AncientBook> findById(Long id) {
        return ancientBookRepository.findById(id);
    }

    @Override
    public List<AncientBook> findByTitleContaining(String title) {
        return ancientBookRepository.findByTitleContaining(title);
    }

    @Override
    public List<AncientBook> findByAuthorContaining(String author) {
        return ancientBookRepository.findByAuthorContaining(author);
    }

    @Override
    public List<AncientBook> findByCulturalLevel(String culturalLevel) {
        return ancientBookRepository.findByCulturalLevel(culturalLevel);
    }

    @Override
    public List<AncientBook> findByDigitizationStatus(String digitizationStatus) {
        return ancientBookRepository.findByDigitizationStatus(digitizationStatus);
    }

    @Override
    public List<AncientBook> findByParentBookId(Long parentBookId) {
        return ancientBookRepository.findByParentBookId(parentBookId);
    }

    @Override
    public List<Object[]> countByCulturalLevel() {
        return ancientBookRepository.countByCulturalLevel();
    }

    @Override
    public List<Object[]> countByDigitizationStatus() {
        return ancientBookRepository.countByDigitizationStatus();
    }

    @Override
    public List<AncientBook> advancedSearch(String title, String author, String culturalLevel, String digitizationStatus) {
        return ancientBookRepository.advancedSearch(title, author, culturalLevel, digitizationStatus);
    }

    @Override
    public AncientBook save(AncientBook ancientBook) {
        return ancientBookRepository.save(ancientBook);
    }

    @Override
    public AncientBook update(AncientBook ancientBook) {
        // 检查古籍是否存在
        Optional<AncientBook> existingBook = ancientBookRepository.findById(ancientBook.getId());
        if (existingBook.isPresent()) {
            return ancientBookRepository.save(ancientBook);
        } else {
            throw new RuntimeException("古籍不存在，无法更新");
        }
    }

    @Override
    public void deleteById(Long id) {
        ancientBookRepository.deleteById(id);
    }

    @Override
    public void deleteAllById(List<Long> ids) {
        ancientBookRepository.deleteAllById(ids);
    }
}