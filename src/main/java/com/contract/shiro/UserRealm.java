package com.contract.shiro;

import com.contract.model.User;
import com.contract.model.Role;
import com.contract.model.Permission;
import com.contract.service.UserService;
import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
import org.springframework.beans.factory.annotation.Autowired;

public class UserRealm extends AuthorizingRealm {

    private UserService userService;

    @Autowired
    public void setUserService(UserService userService) {
        this.userService = userService;
    }

    /**
     * 身份认证
     */
    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken token) throws AuthenticationException {
        UsernamePasswordToken upToken = (UsernamePasswordToken) token;
        String username = upToken.getUsername();
        
        // 根据用户名查询用户信息
        User user = userService.findByUsername(username);
        if (user == null) {
            throw new UnknownAccountException("用户名不存在");
        }
        if (user.getStatus() == 0) {
            throw new LockedAccountException("用户已被锁定");
        }

        // 返回认证信息
        SimpleAuthenticationInfo info = new SimpleAuthenticationInfo(
                user, //  principal
                user.getPassword(), // credentials
                getName() // realmName
        );
        return info;
    }

    /**
     * 授权
     */
    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principals) {
        User user = (User) principals.getPrimaryPrincipal();
        SimpleAuthorizationInfo info = new SimpleAuthorizationInfo();

        // 添加角色权限
        if (user.getRoles() != null) {
            for (Role role : user.getRoles()) {
                info.addRole(role.getName());
                // 添加角色对应的权限
                if (role.getPermissions() != null) {
                    for (Permission permission : role.getPermissions()) {
                        info.addStringPermission(permission.getCode());
                    }
                }
            }
        }

        return info;
    }
}