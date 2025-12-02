package com.esmm.model;

import lombok.Data;
import javax.persistence.*;

/**
 * 研究文献实体类
 */
@Data
@Entity
@Table(name = "research_literature")
public class ResearchLiterature {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 文献标题 */
    private String title;

    /** 文献作者 */
    private String author;

    /** 发表期刊/会议 */
    private String publication;

    /** 发表年份 */
    private Integer publishYear;

    /** 文献链接 */
    private String url;

    /** 摘要 */
    @Lob
    private String abstractText;

    /** 关联的古籍 */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ancient_book_id")
    private AncientBook ancientBook;
}