package com.hazard.config;

import org.apache.shiro.spring.web.ShiroFilterFactoryBean;
import org.apache.shiro.web.mgt.DefaultWebSecurityManager;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.LinkedHashMap;
import java.util.Map;

@Configuration
public class ShiroConfig {

    @Bean
    public ShiroFilterFactoryBean shiroFilterFactoryBean(DefaultWebSecurityManager securityManager) {
        ShiroFilterFactoryBean filterFactoryBean = new ShiroFilterFactoryBean();
        filterFactoryBean.setSecurityManager(securityManager);

        // 配置拦截器链
        Map<String, String> filterChainDefinitionMap = new LinkedHashMap<>();
        
        // 公共资源
        filterChainDefinitionMap.put("/login", "anon");
        filterChainDefinitionMap.put("/logout", "logout");
        filterChainDefinitionMap.put("/css/**", "anon");
        filterChainDefinitionMap.put("/js/**", "anon");
        filterChainDefinitionMap.put("/images/**", "anon");
        
        // 需要认证的资源
        filterChainDefinitionMap.put("/index", "authc");
        filterChainDefinitionMap.put("/chemical/**", "authc");
        filterChainDefinitionMap.put("/purchase/**", "authc");
        filterChainDefinitionMap.put("/inventory/**", "authc");
        
        // 管理员权限
        filterChainDefinitionMap.put("/admin/**", "roles[admin]");
        
        filterFactoryBean.setFilterChainDefinitionMap(filterChainDefinitionMap);
        
        // 登录页面和跳转页面
        filterFactoryBean.setLoginUrl("/login");
        filterFactoryBean.setSuccessUrl("/index");
        filterFactoryBean.setUnauthorizedUrl("/unauthorized");

        return filterFactoryBean;
    }

    @Bean
    public DefaultWebSecurityManager securityManager() {
        DefaultWebSecurityManager securityManager = new DefaultWebSecurityManager();
        // 这里需要设置realm，后面会创建
        // securityManager.setRealm(userRealm());
        return securityManager;
    }

    // @Bean
    // public UserRealm userRealm() {
    //     return new UserRealm();
    // }
}
