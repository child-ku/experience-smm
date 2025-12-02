package com.esmm.realm;

import com.esmm.model.User;
import com.esmm.service.impl.UserServiceImpl;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

/**
 * Shiro用户认证和授权Realm
 */
@Component
public class UserRealm extends AuthorizingRealm {

    @Autowired
    private UserServiceImpl userService;

    /**
     * 授权
     */
    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principals) {
        SimpleAuthorizationInfo authorizationInfo = new SimpleAuthorizationInfo();
        
        // 获取当前登录用户
        User user = (User) principals.getPrimaryPrincipal();
        
        // 添加用户角色作为权限
        if (user != null) {
            authorizationInfo.addRole(user.getUserType().name());
            
            // 如果是管理员，添加所有权限
            if (User.UserType.ADMIN == user.getUserType()) {
                authorizationInfo.addStringPermission("*");
            } else {
                // 根据用户类型添加相应权限
                switch (user.getUserType()) {
                    case TECHNICIAN:
                        authorizationInfo.addStringPermission("task:view");
                        authorizationInfo.addStringPermission("task:update");
                        authorizationInfo.addStringPermission("equipment:view");
                        break;
                    case RESEARCHER:
                        authorizationInfo.addStringPermission("book:view");
                        authorizationInfo.addStringPermission("literature:view");
                        break;
                    case NORMAL:
                        authorizationInfo.addStringPermission("book:view");
                        break;
                }
            }
        }
        
        return authorizationInfo;
    }

    /**
     * 认证
     */
    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken token) throws AuthenticationException {
        // 获取用户名
        String username = (String) token.getPrincipal();
        
        // 根据用户名查询用户
        User user = userService.findByUsername(username);
        
        // 用户不存在
        if (user == null) {
            throw new UnknownAccountException("用户名不存在");
        }
        
        // 用户被禁用
        if (User.UserStatus.DISABLED == user.getStatus()) {
            throw new DisabledAccountException("用户已被禁用");
        }
        
        // 用户被锁定
        if (User.UserStatus.LOCKED == user.getStatus()) {
            throw new LockedAccountException("用户已被锁定");
        }
        
        // 创建认证信息
        SimpleAuthenticationInfo authenticationInfo = new SimpleAuthenticationInfo(
                user, // 主体（用户对象）
                user.getPassword(), // 凭证（加密后的密码）
                ByteSource.Util.bytes(username), // 盐
                getName() // Realm名称
        );
        
        // 更新最后登录时间
        userService.updateLastLoginTime(user.getId());
        
        return authenticationInfo;
    }

    /**
     * 清除缓存
     */
    public void clearCache() {
        PrincipalCollection principals = SecurityUtils.getSubject().getPrincipals();
        super.clearCache(principals);
    }
}