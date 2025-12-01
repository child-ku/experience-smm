package com.esmm.dao;

import com.esmm.entity.MsdsFile;

/**
 * MSDS文件DAO接口
 */
public interface MsdsFileDao extends BaseDao<MsdsFile, Long> {
    
    /**
     * 根据危化品ID查询MSDS文件列表
     */
    java.util.List<MsdsFile> findByChemicalId(Long chemicalId);
    
    /**
     * 查询指定危化品的最新版本MSDS文件
     */
    MsdsFile findLatestByChemicalId(Long chemicalId);
    
    /**
     * 根据文件名称查询MSDS文件
     */
    MsdsFile findByFileName(String fileName);
}