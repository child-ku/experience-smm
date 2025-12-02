package com.esmm.service;

import com.esmm.model.CollectionEquipment;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Map;

/**
 * 采集设备管理服务接口
 */
public interface CollectionEquipmentService {

    /**
     * 保存设备信息
     */
    CollectionEquipment save(CollectionEquipment equipment);

    /**
     * 根据ID查询设备
     */
    CollectionEquipment findById(Long id);

    /**
     * 删除设备
     */
    void deleteById(Long id);

    /**
     * 分页查询设备列表
     */
    Page<CollectionEquipment> findAll(Pageable pageable);

    /**
     * 条件查询设备
     */
    Page<CollectionEquipment> findByCondition(Map<String, Object> condition, Pageable pageable);

    /**
     * 根据设备状态查询设备
     */
    List<CollectionEquipment> findByStatus(CollectionEquipment.EquipmentStatus status);

    /**
     * 根据设备类型查询设备
     */
    List<CollectionEquipment> findByType(CollectionEquipment.EquipmentType type);

    /**
     * 根据设备名称查询设备
     */
    List<CollectionEquipment> findByName(String name);

    /**
     * 更新设备状态
     */
    void updateStatus(Long id, CollectionEquipment.EquipmentStatus status);

    /**
     * 查找可用的设备
     */
    List<CollectionEquipment> findAvailableEquipment();
}