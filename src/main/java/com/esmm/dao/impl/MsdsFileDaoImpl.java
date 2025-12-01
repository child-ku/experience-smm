package com.esmm.dao.impl;

import com.esmm.dao.MsdsFileDao;
import com.esmm.entity.MsdsFile;
import org.springframework.stereotype.Repository;

/**
 * MSDS文件DAO实现类
 */
@Repository
public class MsdsFileDaoImpl extends BaseDaoImpl<MsdsFile, Long> implements MsdsFileDao {
    
    @Override
    public java.util.List<MsdsFile> findByChemicalId(Long chemicalId) {
        String hql = "from MsdsFile where chemical.id = ? order by uploadTime desc";
        return findByHql(hql, chemicalId);
    }
    
    @Override
    public MsdsFile findLatestByChemicalId(Long chemicalId) {
        String hql = "from MsdsFile where chemical.id = ? order by uploadTime desc";
        java.util.List<MsdsFile> list = findByHql(hql, chemicalId);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
    
    @Override
    public MsdsFile findByFileName(String fileName) {
        String hql = "from MsdsFile where fileName = ?";
        java.util.List<MsdsFile> list = findByHql(hql, fileName);
        return list != null && list.size() > 0 ? list.get(0) : null;
    }
}