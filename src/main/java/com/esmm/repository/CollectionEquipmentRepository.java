package com.esmm.repository;

import com.esmm.model.CollectionEquipment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 采集设备数据访问接口
 */
@Repository
public interface CollectionEquipmentRepository extends JpaRepository<CollectionEquipment, Long>, JpaSpecificationExecutor<CollectionEquipment> {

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
    List<CollectionEquipment> findByNameContaining(String name);
}