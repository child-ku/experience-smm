package com.esmm.service.impl;

import com.esmm.model.AncientBook;
import com.esmm.repository.AncientBookRepository;
import com.esmm.service.AncientBookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 古籍档案管理服务实现类
 */
@Service
@Transactional
public class AncientBookServiceImpl implements AncientBookService {

    @Autowired
    private AncientBookRepository ancientBookRepository;

    @Override
    public AncientBook save(AncientBook ancientBook) {
        if (ancientBook.getId() == null) {
            ancientBook.setCreateTime(new Date());
        }
        ancientBook.setUpdateTime(new Date());
        return ancientBookRepository.save(ancientBook);
    }

    @Override
    @Transactional(readOnly = true)
    public AncientBook findById(Long id) {
        return ancientBookRepository.findById(id).orElse(null);
    }

    @Override
    public void deleteById(Long id) {
        ancientBookRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<AncientBook> findAll(Pageable pageable) {
        return ancientBookRepository.findAll(pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<AncientBook> findByCondition(Map<String, Object> condition, Pageable pageable) {
        Specification<AncientBook> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (condition.containsKey("title") && condition.get("title") != null) {
                predicates.add(cb.like(root.get("title"), "%" + condition.get("title") + "%"));
            }
            if (condition.containsKey("author") && condition.get("author") != null) {
                predicates.add(cb.like(root.get("author"), "%" + condition.get("author") + "%"));
            }
            if (condition.containsKey("relicLevel") && condition.get("relicLevel") != null) {
                predicates.add(cb.equal(root.get("relicLevel"), condition.get("relicLevel")));
            }
            if (condition.containsKey("digitalStatus") && condition.get("digitalStatus") != null) {
                predicates.add(cb.equal(root.get("digitalStatus"), condition.get("digitalStatus")));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };

        return ancientBookRepository.findAll(spec, pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AncientBook> findByTitle(String title) {
        return ancientBookRepository.findByTitleContaining(title);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AncientBook> findByAuthor(String author) {
        return ancientBookRepository.findByAuthorContaining(author);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AncientBook> findByRelicLevel(AncientBook.RelicLevel relicLevel) {
        return ancientBookRepository.findByRelicLevel(relicLevel);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AncientBook> findByDigitalStatus(AncientBook.DigitalStatus digitalStatus) {
        return ancientBookRepository.findByDigitalStatus(digitalStatus);
    }

    @Override
    public void updateDigitalStatus(Long id, AncientBook.DigitalStatus status) {
        AncientBook ancientBook = findById(id);
        if (ancientBook != null) {
            ancientBook.setDigitalStatus(status);
            ancientBook.setUpdateTime(new Date());
            ancientBookRepository.save(ancientBook);
        }
    }
}