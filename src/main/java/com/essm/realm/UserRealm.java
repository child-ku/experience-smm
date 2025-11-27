package com.essm.realm;

import com.essm.entity.User;
import com.essm.service.UserService;
import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
import org.springframework.beans.factory.annotation.Autowired;

public class UserRealm extends AuthorizingRealm {
    
    @Autowired
    private UserService userService;
    
    // 授权
    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principals) {
        SimpleAuthorizationInfo authorizationInfo = new SimpleAuthorizationInfo();
        User user = (User) principals.getPrimaryPrincipal();
        // 添加角色
        authorizationInfo.addRole(user.getRole());
        // 添加权限（根据角色分配不同的权限）
        switch (user.getRole()) {
            case "admin":
                authorizationInfo.addStringPermission("*:*");
                break;
            case "manager":
                authorizationInfo.addStringPermission("asset:view");
                authorizationInfo.addStringPermission("asset:edit");
                authorizationInfo.addStringPermission("apply:approve");
                break;
            case "user":
                authorizationInfo.addStringPermission("asset:view");
                authorizationInfo.addStringPermission("apply:submit");
                break;
        }
        return authorizationInfo;
    }
    
    // 认证
    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken token) throws AuthenticationException {
        UsernamePasswordToken usernamePasswordToken = (UsernamePasswordToken) token;
        String username = usernamePasswordToken.getUsername();
        User user = userService.findByUsername(username);
        if (user == null) {
            throw new UnknownAccountException("用户名不存在");
        }
        if (!user.getStatus().equals("active")) {
            throw new LockedAccountException("用户已被锁定");
        }
        // 返回认证信息，使用MD5加密密码
        return new SimpleAuthenticationInfo(user, user.getPassword(), "userRealm");
    }
}