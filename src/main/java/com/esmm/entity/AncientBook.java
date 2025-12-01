package com.esmm.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "ancient_book")
public class AncientBook {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "title", nullable = false)
    private String title;

    @Column(name = "author")
    private String author;

    @Column(name = "version")
    private String version;

    @Column(name = "year")
    private String year;

    @Column(name = "format")
    private String format;

    @Column(name = "size")
    private String size;

    @Column(name = "preservation_status")
    private String preservationStatus;

    @Column(name = "restoration_history", columnDefinition = "TEXT")
    private String restorationHistory;

    @Column(name = "cultural_level")
    private String culturalLevel;

    @Column(name = "digitization_status")
    private String digitizationStatus;

    @Column(name = "parent_book_id")
    private Long parentBookId;

    @Column(name = "research_links", columnDefinition = "TEXT")
    private String researchLinks;

    @Column(name = "created_time")
    private Date createdTime;

    @Column(name = "updated_time")
    private Date updatedTime;

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getVersion() {
        return version;
    }

    public void setVersion(String version) {
        this.version = version;
    }

    public String getYear() {
        return year;
    }

    public void setYear(String year) {
        this.year = year;
    }

    public String getFormat() {
        return format;
    }

    public void setFormat(String format) {
        this.format = format;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public String getPreservationStatus() {
        return preservationStatus;
    }

    public void setPreservationStatus(String preservationStatus) {
        this.preservationStatus = preservationStatus;
    }

    public String getRestorationHistory() {
        return restorationHistory;
    }

    public void setRestorationHistory(String restorationHistory) {
        this.restorationHistory = restorationHistory;
    }

    public String getCulturalLevel() {
        return culturalLevel;
    }

    public void setCulturalLevel(String culturalLevel) {
        this.culturalLevel = culturalLevel;
    }

    public String getDigitizationStatus() {
        return digitizationStatus;
    }

    public void setDigitizationStatus(String digitizationStatus) {
        this.digitizationStatus = digitizationStatus;
    }

    public Long getParentBookId() {
        return parentBookId;
    }

    public void setParentBookId(Long parentBookId) {
        this.parentBookId = parentBookId;
    }

    public String getResearchLinks() {
        return researchLinks;
    }

    public void setResearchLinks(String researchLinks) {
        this.researchLinks = researchLinks;
    }

    public Date getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(Date createdTime) {
        this.createdTime = createdTime;
    }

    public Date getUpdatedTime() {
        return updatedTime;
    }

    public void setUpdatedTime(Date updatedTime) {
        this.updatedTime = updatedTime;
    }

    @Override
    public String toString() {
        return "AncientBook{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", author='" + author + '\'' +
                ", version='" + version + '\'' +
                ", year='" + year + '\'' +
                ", format='" + format + '\'' +
                ", size='" + size + '\'' +
                ", preservationStatus='" + preservationStatus + '\'' +
                ", restorationHistory='" + restorationHistory + '\'' +
                ", culturalLevel='" + culturalLevel + '\'' +
                ", digitizationStatus='" + digitizationStatus + '\'' +
                ", parentBookId=" + parentBookId +
                ", researchLinks='" + researchLinks + '\'' +
                ", createdTime=" + createdTime +
                ", updatedTime=" + updatedTime +
                '}';
    }
}