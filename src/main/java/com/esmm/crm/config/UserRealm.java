package com.esmm.crm.config;

import com.esmm.crm.entity.SysUser;
import com.esmm.crm.service.SysUserService;
import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.HashSet;
import java.util.Set;

public class UserRealm extends AuthorizingRealm {

    @Autowired
    private SysUserService sysUserService;

    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principals) {
        SimpleAuthorizationInfo authorizationInfo = new SimpleAuthorizationInfo();
        SysUser user = (SysUser) principals.getPrimaryPrincipal();
        
        // Here you can add role and permission logic
        // For simplicity, we'll add a default role for all users
        Set<String> roles = new HashSet<>();
        roles.add("user");
        authorizationInfo.setRoles(roles);
        
        return authorizationInfo;
    }

    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken token) throws AuthenticationException {
        String username = (String) token.getPrincipal();
        SysUser user = sysUserService.findByUsername(username);

        if (user == null) {
            throw new UnknownAccountException("用户名不存在");
        }

        if (user.getStatus() == 0) {
            throw new LockedAccountException("用户已被锁定");
        }

        SimpleAuthenticationInfo authenticationInfo = new SimpleAuthenticationInfo(
                user, 
                user.getPassword(), 
                getName()
        );

        return authenticationInfo;
    }
}
