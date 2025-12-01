package com.esmm.service;

import com.esmm.entity.MsdsFile;

import java.util.List;

/**
 * MSDS文件Service接口
 */
public interface MsdsFileService {
    
    /**
     * 保存MSDS文件
     */
    void save(MsdsFile msdsFile);
    
    /**
     * 更新MSDS文件
     */
    void update(MsdsFile msdsFile);
    
    /**
     * 删除MSDS文件
     */
    void delete(Long id);
    
    /**
     * 根据ID查询MSDS文件
     */
    MsdsFile findById(Long id);
    
    /**
     * 根据危化品ID查询MSDS文件列表
     */
    List<MsdsFile> findByChemicalId(Long chemicalId);
    
    /**
     * 查询指定危化品的最新版本MSDS文件
     */
    MsdsFile findLatestByChemicalId(Long chemicalId);
}