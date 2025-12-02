package com.buzzer.realm;

import com.buzzer.entity.User;
import com.buzzer.service.UserService;
import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;

public class CustomRealm extends AuthorizingRealm {

    @Autowired
    private UserService userService;

    /**
     * 授权方法
     * 当用户访问需要权限的资源时，Shiro会调用此方法获取用户的角色和权限
     */
    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principalCollection) {
        // 获取当前登录用户
        User user = (User) principalCollection.getPrimaryPrincipal();
        // 创建授权信息对象
        SimpleAuthorizationInfo authorizationInfo = new SimpleAuthorizationInfo();

        // TODO: 根据实际业务需求，获取用户的角色和权限
        // 这里暂时不实现具体的角色和权限分配，实际项目中需要根据用户角色查询对应的权限

        return authorizationInfo;
    }

    /**
     * 认证方法
     * 当用户登录时，Shiro会调用此方法验证用户身份
     */
    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken authenticationToken) throws AuthenticationException {
        // 转换为UsernamePasswordToken
        UsernamePasswordToken token = (UsernamePasswordToken) authenticationToken;
        // 获取用户名
        String username = token.getUsername();

        // 根据用户名查找用户
        User user = userService.findByUsername(username);

        // 如果用户不存在，抛出UnknownAccountException异常
        if (user == null) {
            throw new UnknownAccountException("用户名或密码错误");
        }

        // 如果用户状态为禁用，抛出LockedAccountException异常
        if (user.getStatus() == 0) {
            throw new LockedAccountException("用户已被禁用");
        }

        // 创建并返回AuthenticationInfo对象
        // 参数说明：
        // 1. principal：用户身份，可以是用户名、用户对象等
        // 2. hashedCredentials：存储在数据库中的加密后的密码
        // 3. credentialsSalt：加密时使用的盐值，这里使用用户名作为盐值
        // 4. realmName：当前Realm的名称
        return new SimpleAuthenticationInfo(
                user, // 用户名
                user.getPassword(), // 加密后的密码
                ByteSource.Util.bytes(user.getUsername()), // 盐值
                getName() // Realm名称
        );
    }

}