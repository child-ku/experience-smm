package com.esmm.service;

import com.esmm.model.AncientBook;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Map;

/**
 * 古籍档案管理服务接口
 */
public interface AncientBookService {

    /**
     * 保存古籍信息
     */
    AncientBook save(AncientBook ancientBook);

    /**
     * 根据ID查询古籍
     */
    AncientBook findById(Long id);

    /**
     * 删除古籍
     */
    void deleteById(Long id);

    /**
     * 分页查询古籍列表
     */
    Page<AncientBook> findAll(Pageable pageable);

    /**
     * 条件查询古籍
     */
    Page<AncientBook> findByCondition(Map<String, Object> condition, Pageable pageable);

    /**
     * 根据题名查询古籍
     */
    List<AncientBook> findByTitle(String title);

    /**
     * 根据作者查询古籍
     */
    List<AncientBook> findByAuthor(String author);

    /**
     * 根据文物级别查询古籍
     */
    List<AncientBook> findByRelicLevel(AncientBook.RelicLevel relicLevel);

    /**
     * 根据数字化状态查询古籍
     */
    List<AncientBook> findByDigitalStatus(AncientBook.DigitalStatus digitalStatus);

    /**
     * 更新古籍数字化状态
     */
    void updateDigitalStatus(Long id, AncientBook.DigitalStatus status);
}