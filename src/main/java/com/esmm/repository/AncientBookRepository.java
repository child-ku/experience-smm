package com.esmm.repository;

import com.esmm.entity.AncientBook;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface AncientBookRepository extends JpaRepository<AncientBook, Long> {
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
    @Query("SELECT b.culturalLevel, COUNT(b) FROM AncientBook b GROUP BY b.culturalLevel")
    List<Object[]> countByCulturalLevel();

    // 统计不同数字化状态的古籍数量
    @Query("SELECT b.digitizationStatus, COUNT(b) FROM AncientBook b GROUP BY b.digitizationStatus")
    List<Object[]> countByDigitizationStatus();

    // 高级查询：根据题名、作者、文物级别、数字化状态组合查询
    @Query("SELECT b FROM AncientBook b WHERE " +
            "(:title IS NULL OR b.title LIKE %:title%) AND " +
            "(:author IS NULL OR b.author LIKE %:author%) AND " +
            "(:culturalLevel IS NULL OR b.culturalLevel = :culturalLevel) AND " +
            "(:digitizationStatus IS NULL OR b.digitizationStatus = :digitizationStatus)")
    List<AncientBook> advancedSearch(@Param("title") String title,
                                        @Param("author") String author,
                                        @Param("culturalLevel") String culturalLevel,
                                        @Param("digitizationStatus") String digitizationStatus);
}