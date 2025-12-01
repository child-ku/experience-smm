package com.esmm.service;

import com.esmm.entity.AncientBook;

import java.util.List;
import java.util.Optional;

public interface AncientBookService {
    // 查找所有古籍
    List<AncientBook> findAll();

    // 根据ID查找古籍
    Optional<AncientBook> findById(Long id);

    // 根据题名模糊查询
    List<AncientBook> findByTitleContaining(String title);

    // 根据作者模糊查询
    List<AncientBook> findByAuthorContaining(String author);

    // 根据文物级别查询
    List<AncientBook> findByCulturalLevel(String culturalLevel);

    // 根据数字化状态查询
    List<AncientBook> findByDigitizationStatus(String digitizationStatus);

    // 根据父古籍ID查询同一古籍的不同版本
    List<AncientBook> findByParentBookId(Long parentBookId);

    // 统计不同文物级别的古籍数量
    List<Object[]> countByCulturalLevel();

    // 统计不同数字化状态的古籍数量
    List<Object[]> countByDigitizationStatus();

    // 高级查询：根据题名、作者、文物级别、数字化状态组合查询
    List<AncientBook> advancedSearch(String title, String author, String culturalLevel, String digitizationStatus);

    // 保存古籍
    AncientBook save(AncientBook ancientBook);

    // 更新古籍
    AncientBook update(AncientBook ancientBook);

    // 删除古籍
    void deleteById(Long id);

    // 批量删除古籍
    void deleteAllById(List<Long> ids);
}