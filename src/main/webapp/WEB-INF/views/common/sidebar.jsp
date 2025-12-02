<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<aside class="sidebar">
    <div class="sidebar-header">
        <div class="sidebar-logo">
            <i class="icon-library"></i>
            <span>系统菜单</span>
        </div>
        <button class="sidebar-toggle" id="sidebarToggle">
            <i class="icon-chevron-left"></i>
        </button>
    </div>
    
    <div class="sidebar-content">
        <nav class="sidebar-menu">
            <!-- 系统概览 -->
            <li class="menu-item" data-menu="dashboard">
                <a href="${pageContext.request.contextPath}/index" class="menu-link">
                    <i class="icon-dashboard"></i>
                    <span class="menu-text">系统概览</span>
                </a>
            </li>
            
            <!-- 古籍管理 -->
            <li class="menu-item menu-group" data-menu="ancientBook">
                <a href="#" class="menu-link menu-toggle">
                    <i class="icon-book"></i>
                    <span class="menu-text">古籍管理</span>
                    <i class="icon-chevron-down menu-arrow"></i>
                </a>
                <ul class="menu-children">
                    <li><a href="${pageContext.request.contextPath}/ancientBook/list" class="menu-child-link">古籍列表</a></li>
                    <li><a href="${pageContext.request.contextPath}/ancientBook/add" class="menu-child-link">添加古籍</a></li>
                    <li><a href="${pageContext.request.contextPath}/ancientBook/statistics" class="menu-child-link">古籍统计</a></li>
                </ul>
            </li>
            
            <!-- 数字化任务 -->
            <li class="menu-item menu-group" data-menu="digitizationTask">
                <a href="#" class="menu-link menu-toggle">
                    <i class="icon-task"></i>
                    <span class="menu-text">数字化任务</span>
                    <i class="icon-chevron-down menu-arrow"></i>
                </a>
                <ul class="menu-children">
                    <li><a href="${pageContext.request.contextPath}/digitizationTask/list" class="menu-child-link">任务列表</a></li>
                    <li><a href="${pageContext.request.contextPath}/digitizationTask/add" class="menu-child-link">添加任务</a></li>
                    <li><a href="${pageContext.request.contextPath}/digitizationTask/statistics" class="menu-child-link">任务统计</a></li>
                    <li><a href="${pageContext.request.contextPath}/digitizationTask/calendar" class="menu-child-link">任务日历</a></li>
                </ul>
            </li>
            
            <!-- 采集设备 -->
            <li class="menu-item menu-group" data-menu="collectionEquipment">
                <a href="#" class="menu-link menu-toggle">
                    <i class="icon-device"></i>
                    <span class="menu-text">采集设备</span>
                    <i class="icon-chevron-down menu-arrow"></i>
                </a>
                <ul class="menu-children">
                    <li><a href="${pageContext.request.contextPath}/collectionEquipment/list" class="menu-child-link">设备列表</a></li>
                    <li><a href="${pageContext.request.contextPath}/collectionEquipment/add" class="menu-child-link">添加设备</a></li>
                    <li><a href="${pageContext.request.contextPath}/collectionEquipment/maintenance" class="menu-child-link">维护记录</a></li>
                    <li><a href="${pageContext.request.contextPath}/collectionEquipment/statistics" class="menu-child-link">设备统计</a></li>
                </ul>
            </li>
            
            <!-- 用户管理 -->
            <li class="menu-item menu-group" data-menu="user">
                <a href="#" class="menu-link menu-toggle">
                    <i class="icon-user"></i>
                    <span class="menu-text">用户管理</span>
                    <i class="icon-chevron-down menu-arrow"></i>
                </a>
                <ul class="menu-children">
                    <li><a href="${pageContext.request.contextPath}/user/list" class="menu-child-link">用户列表</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/add" class="menu-child-link">添加用户</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/role" class="menu-child-link">角色管理</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/permissions" class="menu-child-link">权限管理</a></li>
                </ul>
            </li>
            
            <!-- 系统管理 -->
            <li class="menu-item menu-group" data-menu="system">
                <a href="#" class="menu-link menu-toggle">
                    <i class="icon-cog"></i>
                    <span class="menu-text">系统管理</span>
                    <i class="icon-chevron-down menu-arrow"></i>
                </a>
                <ul class="menu-children">
                    <li><a href="${pageContext.request.contextPath}/system/logs" class="menu-child-link">系统日志</a></li>
                    <li><a href="${pageContext.request.contextPath}/system/settings" class="menu-child-link">系统设置</a></li>
                    <li><a href="${pageContext.request.contextPath}/system/backup" class="menu-child-link">数据备份</a></li>
                </ul>
            </li>
            
            <!-- 帮助文档 -->
            <li class="menu-item" data-menu="help">
                <a href="${pageContext.request.contextPath}/help" class="menu-link">
                    <i class="icon-help"></i>
                    <span class="menu-text">帮助文档</span>
                </a>
            </li>
        </nav>
    </div>
</aside>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        // 侧边栏折叠/展开功能
        const sidebarToggle = document.getElementById('sidebarToggle');
        const sidebar = document.querySelector('.sidebar');
        const mainContent = document.querySelector('.main-content');
        
        if (sidebarToggle && sidebar && mainContent) {
            sidebarToggle.addEventListener('click', function() {
                sidebar.classList.toggle('collapsed');
                mainContent.classList.toggle('expanded');
                
                const icon = this.querySelector('i');
                if (icon.classList.contains('icon-chevron-left')) {
                    icon.classList.remove('icon-chevron-left');
                    icon.classList.add('icon-chevron-right');
                } else {
                    icon.classList.remove('icon-chevron-right');
                    icon.classList.add('icon-chevron-left');
                }
                
                // 保存侧边栏状态到localStorage
                const isCollapsed = sidebar.classList.contains('collapsed');
                localStorage.setItem('sidebarCollapsed', isCollapsed);
            });
            
            // 从localStorage恢复侧边栏状态
            const savedState = localStorage.getItem('sidebarCollapsed');
            if (savedState === 'true') {
                sidebar.classList.add('collapsed');
                mainContent.classList.add('expanded');
                const icon = sidebarToggle.querySelector('i');
                icon.classList.remove('icon-chevron-left');
                icon.classList.add('icon-chevron-right');
            }
        }
        
        // 侧边栏子菜单展开/折叠
        const menuToggles = document.querySelectorAll('.menu-toggle');
        menuToggles.forEach(toggle => {
            toggle.addEventListener('click', function(e) {
                e.preventDefault();
                
                const menuItem = this.closest('.menu-item');
                const menuChildren = menuItem.querySelector('.menu-children');
                const menuArrow = this.querySelector('.menu-arrow');
                
                menuItem.classList.toggle('open');
                menuChildren.classList.toggle('show');
                
                if (menuArrow.classList.contains('icon-chevron-down')) {
                    menuArrow.classList.remove('icon-chevron-down');
                    menuArrow.classList.add('icon-chevron-up');
                } else {
                    menuArrow.classList.remove('icon-chevron-up');
                    menuArrow.classList.add('icon-chevron-down');
                }
            });
        });
        
        // 根据当前页面路径自动展开对应的菜单项
        const currentPath = window.location.pathname;
        
        // 检查是否包含特定路径
        if (currentPath.includes('/ancientBook/')) {
            openMenuGroup('ancientBook');
        } else if (currentPath.includes('/digitizationTask/')) {
            openMenuGroup('digitizationTask');
        } else if (currentPath.includes('/collectionEquipment/')) {
            openMenuGroup('collectionEquipment');
        } else if (currentPath.includes('/user/')) {
            openMenuGroup('user');
        } else if (currentPath.includes('/system/')) {
            openMenuGroup('system');
        }
        
        // 高亮当前页面的菜单项
        const menuLinks = document.querySelectorAll('.menu-link, .menu-child-link');
        menuLinks.forEach(link => {
            if (link.getAttribute('href') === currentPath || 
                (currentPath.includes('/ancientBook/') && link.getAttribute('href').includes('/ancientBook/')) ||
                (currentPath.includes('/digitizationTask/') && link.getAttribute('href').includes('/digitizationTask/')) ||
                (currentPath.includes('/collectionEquipment/') && link.getAttribute('href').includes('/collectionEquipment/')) ||
                (currentPath.includes('/user/') && link.getAttribute('href').includes('/user/')) ||
                (currentPath.includes('/system/') && link.getAttribute('href').includes('/system/'))) {
                link.classList.add('active');
            }
        });
        
        // 展开菜单组函数
        function openMenuGroup(groupName) {
            const menuGroup = document.querySelector(`.menu-item[data-menu="${groupName}"]`);
            if (menuGroup) {
                menuGroup.classList.add('open');
                
                const menuChildren = menuGroup.querySelector('.menu-children');
                if (menuChildren) {
                    menuChildren.classList.add('show');
                }
                
                const menuArrow = menuGroup.querySelector('.menu-arrow');
                if (menuArrow) {
                    menuArrow.classList.remove('icon-chevron-down');
                    menuArrow.classList.add('icon-chevron-up');
                }
            }
        }
        
        // 权限控制：根据用户角色显示/隐藏菜单项
        const userRole = '${sessionScope.currentUser.role}';
        
        // 为不同角色设置不同的权限控制
        if (userRole === 'VIEWER') {
            // 查看员只能查看，隐藏添加/编辑等操作
            const actionLinks = document.querySelectorAll('.menu-child-link[href*="/add"], 
                                                          .menu-child-link[href*="/role"], 
                                                          .menu-child-link[href*="/permissions"], 
                                                          .menu-child-link[href*="/settings"], 
                                                          .menu-child-link[href*="/backup"]');
            actionLinks.forEach(link => {
                link.closest('li').style.display = 'none';
            });
        } else if (userRole === 'OPERATOR') {
            // 操作员不能管理系统设置
            const systemSettingsLinks = document.querySelectorAll('.menu-child-link[href*="/system/settings"], 
                                                                 .menu-child-link[href*="/system/backup"]');
            systemSettingsLinks.forEach(link => {
                link.closest('li').style.display = 'none';
            });
        }
    });
</script>