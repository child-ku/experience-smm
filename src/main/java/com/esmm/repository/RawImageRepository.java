package com.esmm.repository;

import com.esmm.model.RawImage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 原始图像数据访问接口
 */
@Repository
public interface RawImageRepository extends JpaRepository<RawImage, Long> {

    /**
     * 根据任务ID查询图像
     */
    List<RawImage> findByDigitizationTaskId(Long taskId);

    /**
     * 根据存储状态查询图像
     */
    List<RawImage> findByStorageStatus(RawImage.StorageStatus storageStatus);

    /**
     * 根据文件名查询图像
     */
    List<RawImage> findByFileNameContaining(String fileName);
}