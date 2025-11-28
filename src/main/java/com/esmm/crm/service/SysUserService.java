package com.esmm.crm.service;

import com.esmm.crm.entity.SysUser;

public interface SysUserService {
    SysUser findByUsername(String username);
    SysUser save(SysUser user);
}
