package com.essm.shiro;

import com.essm.entity.User;
import com.essm.entity.Role;
import com.essm.entity.Permission;
import com.essm.service.UserService;
import com.essm.service.RoleService;
import com.essm.service.PermissionService;
import com.essm.service.UserRoleService;
import com.essm.service.RolePermissionService;
import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
import org.apache.shiro.util.ByteSource;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

public class CustomRealm extends AuthorizingRealm {
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private RoleService roleService;
    
    @Autowired
    private PermissionService permissionService;
    
    @Autowired
    private UserRoleService userRoleService;
    
    @Autowired
    private RolePermissionService rolePermissionService;
    
    /**
     * 授权
     */
    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principals) {
        // 获取用户名
        String username = (String) principals.getPrimaryPrincipal();
        
        // 根据用户名查询用户
        User user = userService.findByUsername(username).orElse(null);
        if (user == null) {
            return null;
        }
        
        SimpleAuthorizationInfo authorizationInfo = new SimpleAuthorizationInfo();
        
        // 查询用户角色
        List<com.essm.entity.UserRole> userRoles = userRoleService.findByUserId(user.getId());
        Set<String> roleNames = userRoles.stream()
                .map(userRole -> {
                    Role role = roleService.findById(userRole.getRoleId()).orElse(null);
                    return role != null ? role.getRoleName() : null;
                })
                .collect(Collectors.toSet());
        
        // 设置角色
        authorizationInfo.setRoles(roleNames);
        
        // 查询角色权限
        Set<String> permissions = roleNames.stream()
                .flatMap(roleName -> {
                    Role role = roleService.findByRoleName(roleName).orElse(null);
                    if (role == null) {
                        return java.util.stream.Stream.empty();
                    }
                    
                    List<com.essm.entity.RolePermission> rolePermissions = rolePermissionService.findByRoleId(role.getId());
                    return rolePermissions.stream()
                            .map(rolePermission -> {
                                Permission permission = permissionService.findById(rolePermission.getPermissionId()).orElse(null);
                                return permission != null ? permission.getPermissionName() : null;
                            });
                })
                .collect(Collectors.toSet());
        
        // 设置权限
        authorizationInfo.setStringPermissions(permissions);
        
        return authorizationInfo;
    }
    
    /**
     * 认证
     */
    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken token) throws AuthenticationException {
        // 获取用户输入的用户名和密码
        String username = (String) token.getPrincipal();
        String password = new String((char[]) token.getCredentials());
        
        // 根据用户名查询用户
        User user = userService.findByUsername(username).orElse(null);
        
        // 用户不存在
        if (user == null) {
            throw new UnknownAccountException("用户不存在");
        }
        
        // 用户被禁用
        if ("inactive".equals(user.getStatus())) {
            throw new LockedAccountException("用户已被禁用");
        }
        
        // 密码错误
        if (!user.getPassword().equals(password)) {
            throw new IncorrectCredentialsException("密码错误");
        }
        
        // 认证成功，返回认证信息
        SimpleAuthenticationInfo authenticationInfo = new SimpleAuthenticationInfo(
                user.getUsername(),
                user.getPassword(),
                ByteSource.Util.bytes(user.getSalt()),
                getName()
        );
        
        return authenticationInfo;
    }
}