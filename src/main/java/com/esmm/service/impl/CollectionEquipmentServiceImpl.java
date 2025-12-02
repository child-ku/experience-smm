package com.esmm.service.impl;

import com.esmm.model.CollectionEquipment;
import com.esmm.repository.CollectionEquipmentRepository;
import com.esmm.service.CollectionEquipmentService;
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
 * 采集设备管理服务实现类
 */
@Service
@Transactional
public class CollectionEquipmentServiceImpl implements CollectionEquipmentService {

    @Autowired
    private CollectionEquipmentRepository collectionEquipmentRepository;

    @Override
    public CollectionEquipment save(CollectionEquipment equipment) {
        if (equipment.getId() == null) {
            equipment.setCreateTime(new Date());
            equipment.setStatus(CollectionEquipment.EquipmentStatus.AVAILABLE);
        }
        equipment.setUpdateTime(new Date());
        return collectionEquipmentRepository.save(equipment);
    }

    @Override
    @Transactional(readOnly = true)
    public CollectionEquipment findById(Long id) {
        return collectionEquipmentRepository.findById(id).orElse(null);
    }

    @Override
    public void deleteById(Long id) {
        collectionEquipmentRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<CollectionEquipment> findAll(Pageable pageable) {
        return collectionEquipmentRepository.findAll(pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<CollectionEquipment> findByCondition(Map<String, Object> condition, Pageable pageable) {
        Specification<CollectionEquipment> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (condition.containsKey("name") && condition.get("name") != null) {
                predicates.add(cb.like(root.get("name"), "%" + condition.get("name") + "%"));
            }
            if (condition.containsKey("type") && condition.get("type") != null) {
                predicates.add(cb.equal(root.get("type"), condition.get("type")));
            }
            if (condition.containsKey("status") && condition.get("status") != null) {
                predicates.add(cb.equal(root.get("status"), condition.get("status")));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };

        return collectionEquipmentRepository.findAll(spec, pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CollectionEquipment> findByStatus(CollectionEquipment.EquipmentStatus status) {
        return collectionEquipmentRepository.findByStatus(status);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CollectionEquipment> findByType(CollectionEquipment.EquipmentType type) {
        return collectionEquipmentRepository.findByType(type);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CollectionEquipment> findByName(String name) {
        return collectionEquipmentRepository.findByNameContaining(name);
    }

    @Override
    public void updateStatus(Long id, CollectionEquipment.EquipmentStatus status) {
        CollectionEquipment equipment = findById(id);
        if (equipment != null) {
            equipment.setStatus(status);
            equipment.setUpdateTime(new Date());
            collectionEquipmentRepository.save(equipment);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public List<CollectionEquipment> findAvailableEquipment() {
        return collectionEquipmentRepository.findByStatus(CollectionEquipment.EquipmentStatus.AVAILABLE);
    }
}