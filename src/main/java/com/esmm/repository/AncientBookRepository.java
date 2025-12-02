package com.esmm.repository;

import com.esmm.model.AncientBook;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 古籍档案数据访问接口
 */
@Repository
public interface AncientBookRepository extends JpaRepository<AncientBook, Long>, JpaSpecificationExecutor<AncientBook> {

    /**
     * 根据题名查询古籍
     */
    List<AncientBook> findByTitleContaining(String title);

    /**
     * 根据作者查询古籍
     */
    List<AncientBook> findByAuthorContaining(String author);

    /**
     * 根据文物级别查询古籍
     */
    List<AncientBook> findByRelicLevel(AncientBook.RelicLevel relicLevel);

    /**
     * 根据数字化状态查询古籍
     */
    List<AncientBook> findByDigitalStatus(AncientBook.DigitalStatus digitalStatus);
}