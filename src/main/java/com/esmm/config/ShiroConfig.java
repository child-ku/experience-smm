package com.esmm.config;

import org.apache.shiro.spring.web.ShiroFilterFactoryBean;
import org.apache.shiro.web.mgt.DefaultWebSecurityManager;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.LinkedHashMap;
import java.util.Map;

@Configuration
public class ShiroConfig {

    @Bean
    public ShiroFilterFactoryBean shiroFilter(DefaultWebSecurityManager securityManager) {
        ShiroFilterFactoryBean shiroFilterFactoryBean = new ShiroFilterFactoryBean();
        shiroFilterFactoryBean.setSecurityManager(securityManager);

        // 配置登录页面
        shiroFilterFactoryBean.setLoginUrl("/login");
        // 配置登录成功页面
        shiroFilterFactoryBean.setSuccessUrl("/index");
        // 配置未授权页面
        shiroFilterFactoryBean.setUnauthorizedUrl("/unauthorized");

        // 配置拦截规则
        Map<String, String> filterChainDefinitionMap = new LinkedHashMap<>();
        // 静态资源允许匿名访问
        filterChainDefinitionMap.put("/static/**", "anon");
        // 登录页面允许匿名访问
        filterChainDefinitionMap.put("/login", "anon");
        // 注册页面允许匿名访问
        filterChainDefinitionMap.put("/register", "anon");
        // 其他所有页面需要认证
        filterChainDefinitionMap.put("/**", "authc");

        shiroFilterFactoryBean.setFilterChainDefinitionMap(filterChainDefinitionMap);
        return shiroFilterFactoryBean;
    }

    @Bean
    public DefaultWebSecurityManager securityManager() {
        DefaultWebSecurityManager securityManager = new DefaultWebSecurityManager();
        // 配置Realm
        securityManager.setRealm(userRealm());
        return securityManager;
    }

    @Bean
    public UserRealm userRealm() {
        return new UserRealm();
    }
}
