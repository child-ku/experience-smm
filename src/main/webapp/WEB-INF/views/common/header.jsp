<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<header class="header">
    <div class="header-container">
        <div class="header-left">
            <div class="logo">
                <a href="${pageContext.request.contextPath}/index">
                    <span class="logo-text">数字化古籍管理系统</span>
                </a>
            </div>
        </div>
        
        <div class="header-center">
            <nav class="top-nav">
                <ul class="nav-menu">
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/index" class="nav-link">
                            <i class="icon-home"></i> 首页
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/ancientBook/list" class="nav-link">
                            <i class="icon-book"></i> 古籍管理
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/digitizationTask/list" class="nav-link">
                            <i class="icon-task"></i> 任务管理
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/collectionEquipment/list" class="nav-link">
                            <i class="icon-device"></i> 设备管理
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/user/list" class="nav-link">
                            <i class="icon-user"></i> 用户管理
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
        
        <div class="header-right">
            <div class="header-actions">
                <div class="action-item">
                    <a href="${pageContext.request.contextPath}/notification" class="action-link" title="通知">
                        <i class="icon-bell"></i>
                        <span class="badge">3</span>
                    </a>
                </div>
                
                <div class="action-item">
                    <a href="${pageContext.request.contextPath}/help" class="action-link" title="帮助">
                        <i class="icon-help"></i>
                    </a>
                </div>
                
                <div class="action-item">
                    <a href="${pageContext.request.contextPath}/settings" class="action-link" title="设置">
                        <i class="icon-settings"></i>
                    </a>
                </div>
                
                <div class="user-profile">
                    <div class="profile-dropdown">
                        <button class="profile-button">
                            <div class="profile-info">
                                <div class="avatar">
                                    <i class="icon-user-circle"></i>
                                </div>
                                <div class="user-details">
                                    <span class="user-name">${sessionScope.currentUser.realName}</span>
                                    <span class="user-role">${sessionScope.currentUser.role}</span>
                                </div>
                                <i class="icon-chevron-down"></i>
                            </div>
                        </button>
                        
                        <div class="profile-menu">
                            <ul>
                                <li><a href="${pageContext.request.contextPath}/user/profile">
                                    <i class="icon-user"></i> 个人资料
                                </a></li>
                                <li><a href="${pageContext.request.contextPath}/user/password">
                                    <i class="icon-lock"></i> 修改密码
                                </a></li>
                                <li><a href="${pageContext.request.contextPath}/user/logs">
                                    <i class="icon-history"></i> 操作日志
                                </a></li>
                                <li class="divider"></li>
                                <li><a href="${pageContext.request.contextPath}/user/settings">
                                    <i class="icon-cog"></i> 账户设置
                                </a></li>
                                <li><a href="${pageContext.request.contextPath}/logout" onclick="return confirm('确定要退出登录吗？')">
                                    <i class="icon-sign-out"></i> 退出登录
                                </a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>

<script>
    // 用户下拉菜单交互
    document.addEventListener('DOMContentLoaded', function() {
        const profileButton = document.querySelector('.profile-button');
        const profileMenu = document.querySelector('.profile-menu');
        
        if (profileButton && profileMenu) {
            profileButton.addEventListener('click', function() {
                profileMenu.classList.toggle('active');
            });
            
            // 点击其他地方关闭下拉菜单
            document.addEventListener('click', function(event) {
                if (!profileButton.contains(event.target) && !profileMenu.contains(event.target)) {
                    profileMenu.classList.remove('active');
                }
            });
        }
        
        // 高亮当前导航项
        const currentPath = window.location.pathname;
        const navLinks = document.querySelectorAll('.nav-link');
        
        navLinks.forEach(link => {
            if (link.getAttribute('href') === currentPath || 
                (currentPath.includes('/ancientBook/') && link.getAttribute('href').includes('/ancientBook/')) ||
                (currentPath.includes('/digitizationTask/') && link.getAttribute('href').includes('/digitizationTask/')) ||
                (currentPath.includes('/collectionEquipment/') && link.getAttribute('href').includes('/collectionEquipment/')) ||
                (currentPath.includes('/user/') && link.getAttribute('href').includes('/user/'))) {
                link.classList.add('active');
            }
        });
    });
</script>