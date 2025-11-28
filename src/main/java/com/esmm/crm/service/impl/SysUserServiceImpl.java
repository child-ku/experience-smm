package com.esmm.crm.service.impl;

import com.esmm.crm.entity.SysUser;
import com.esmm.crm.repository.SysUserRepository;
import com.esmm.crm.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class SysUserServiceImpl implements SysUserService {

    @Autowired
    private SysUserRepository sysUserRepository;

    @Override
    public SysUser findByUsername(String username) {
        return sysUserRepository.findByUsername(username);
    }

    @Override
    public SysUser save(SysUser user) {
        return sysUserRepository.save(user);
    }
}
