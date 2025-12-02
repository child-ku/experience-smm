package com.esmm.model;

import lombok.Data;
import javax.persistence.*;
import java.util.Date;
import java.util.List;

/**
 * 古籍档案实体类
 */
@Data
@Entity
@Table(name = "ancient_book")
public class AncientBook {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** 题名 */
    private String title;

    /** 作者 */
    private String author;

    /** 版本 */
    private String version;

    /** 年代 */
    private String age;

    /** 版式 */
    private String format;

    /** 尺寸 */
    private String size;

    /** 保存状态 */
    private String preservationStatus;

    /** 修复历史 */
    @Lob
    private String restorationHistory;

    /** 文物级别 */
    @Enumerated(EnumType.STRING)
    private RelicLevel relicLevel;

    /** 数字化状态 */
    @Enumerated(EnumType.STRING)
    private DigitalStatus digitalStatus;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /** 备注 */
    private String remark;

    /** 相关研究文献链接 */
    @OneToMany(mappedBy = "ancientBook", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<ResearchLiterature> researchLiteratures;

    /** 数字化采集任务 */
    @OneToOne(mappedBy = "ancientBook", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private DigitizationTask digitizationTask;

    /** 文物级别枚举 */
    public enum RelicLevel {
        FIRST_LEVEL, SECOND_LEVEL, COMMON
    }

    /** 数字化状态枚举 */
    public enum DigitalStatus {
        PENDING, COLLECTING, PROCESSING, PUBLISHED, ARCHIVED
    }
}