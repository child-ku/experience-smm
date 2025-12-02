<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>客户管理 - 瓶装水订单管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }

        /* 头部样式 */
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-left h1 {
            font-size: 24px;
            font-weight: 600;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* 主容器样式 */
        .main-container {
            display: flex;
            min-height: calc(100vh - 70px);
        }

        /* 侧边栏样式 */
        .sidebar {
            width: 250px;
            background: white;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.05);
            padding: 20px 0;
        }

        .menu-item {
            padding: 15px 30px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #666;
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }

        .menu-item:hover {
            background: #f5f7fa;
            color: #667eea;
            border-left-color: #667eea;
        }

        .menu-item.active {
            background: #f0f2f5;
            color: #667eea;
            border-left-color: #667eea;
            font-weight: 500;
        }

        .menu-icon {
            font-size: 18px;
        }

        /* 主内容区域样式 */
        .content {
            flex: 1;
            padding: 30px;
            overflow-y: auto;
        }

        .content-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .content-header h2 {
            color: #333;
            font-size: 28px;
            font-weight: 600;
        }

        .add-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        /* 搜索区域样式 */
        .search-container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }

        .search-form {
            display: flex;
            gap: 15px;
            align-items: flex-end;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .form-group label {
            color: #666;
            font-size: 14px;
            font-weight: 500;
        }

        .form-group input {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            min-width: 200px;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
        }

        .search-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: background 0.3s ease;
        }

        .search-btn:hover {
            background: #5568d3;
        }

        .reset-btn {
            background: #f5f7fa;
            color: #666;
            border: 1px solid #ddd;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .reset-btn:hover {
            background: #e9ecef;
            border-color: #ccc;
        }

        /* 客户列表样式 */
        .customer-list-container {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .customer-table {
            width: 100%;
            border-collapse: collapse;
        }

        .customer-table th {
            background: #f5f7fa;
            color: #666;
            padding: 12px 15px;
            text-align: left;
            font-weight: 500;
            font-size: 14px;
            border-bottom: 2px solid #e9ecef;
        }

        .customer-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
        }

        .customer-table tbody tr:hover {
            background: #f9f9f9;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-badge.active {
            background: #d1e7dd;
            color: #0f5132;
        }

        .status-badge.inactive {
            background: #f8d7da;
            color: #842029;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .action-btn {
            padding: 4px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .action-btn.view {
            background: #e3f2fd;
            color: #1976d2;
        }

        .action-btn.view:hover {
            background: #bbdefb;
        }

        .action-btn.edit {
            background: #fff3e0;
            color: #f57c00;
        }

        .action-btn.edit:hover {
            background: #ffe0b2;
        }

        .action-btn.delete {
            background: #ffebee;
            color: #d32f2f;
        }

        .action-btn.delete:hover {
            background: #ffcdd2;
        }

        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #999;
        }

        .empty-state-icon {
            font-size: 48px;
            margin-bottom: 15px;
            opacity: 0.5;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .main-container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 10px 0;
            }

            .menu-item {
                padding: 12px 20px;
            }

            .content {
                padding: 20px;
            }

            .content-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .search-form {
                flex-direction: column;
                align-items: stretch;
            }

            .form-group input {
                min-width: auto;
            }

            .customer-table {
                font-size: 12px;
            }

            .customer-table th,
            .customer-table td {
                padding: 8px 10px;
            }

            .action-buttons {
                flex-direction: column;
            }

            .action-btn {
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <!-- 头部 -->
    <div class="header">
        <div class="header-left">
            <h1>瓶装水订单管理系统</h1>
        </div>
        <div class="header-right">
            <div class="user-info">
                <div class="user-avatar">${currentUser.realName != null ? currentUser.realName.substring(0, 1) : currentUser.username.substring(0, 1)}</div>
                <span>${currentUser.realName != null ? currentUser.realName : currentUser.username}</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">退出登录</a>
        </div>
    </div>

    <!-- 主容器 -->
    <div class="main-container">
        <!-- 侧边栏 -->
        <div class="sidebar">
            <a href="${pageContext.request.contextPath}/index" class="menu-item">
                <span class="menu-icon">📊</span>
                <span>系统概览</span>
            </a>
            <a href="${pageContext.request.contextPath}/customer/list" class="menu-item active">
                <span class="menu-icon">👥</span>
                <span>客户管理</span>
            </a>
            <a href="${pageContext.request.contextPath}/order/list" class="menu-item">
                <span class="menu-icon">📝</span>
                <span>订单管理</span>
            </a>
            <a href="${pageContext.request.contextPath}/order/self-order" class="menu-item">
                <span class="menu-icon">🛒</span>
                <span>自助下单</span>
            </a>
        </div>

        <!-- 主内容区域 -->
        <div class="content">
            <div class="content-header">
                <h2>客户管理</h2>
                <a href="${pageContext.request.contextPath}/customer/add" class="add-btn">
                    <span>➕</span>
                    <span>添加客户</span>
                </a>
            </div>

            <!-- 搜索区域 -->
            <div class="search-container">
                <form action="${pageContext.request.contextPath}/customer/list" method="get" class="search-form">
                    <div class="form-group">
                        <label for="name">客户姓名</label>
                        <input type="text" id="name" name="name" value="${name != null ? name : ''}" placeholder="请输入客户姓名">
                    </div>
                    <div class="form-group">
                        <label for="phone">手机号码</label>
                        <input type="text" id="phone" name="phone" value="${phone != null ? phone : ''}" placeholder="请输入手机号码">
                    </div>
                    <div class="form-group">
                        <button type="submit" class="search-btn">搜索</button>
                        <button type="button" class="reset-btn" onclick="window.location.href='${pageContext.request.contextPath}/customer/list'">重置</button>
                    </div>
                </form>
            </div>

            <!-- 客户列表 -->
            <div class="customer-list-container">
                <table class="customer-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>客户姓名</th>
                            <th>手机号码</th>
                            <th>地址</th>
                            <th>偏好品牌</th>
                            <th>信用额度</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${empty customerList}">
                            <tr>
                                <td colspan="8">
                                    <div class="empty-state">
                                        <div class="empty-state-icon">👥</div>
                                        <p>暂无客户数据</p>
                                        <a href="${pageContext.request.contextPath}/customer/add" class="add-btn">
                                            <span>➕</span>
                                            <span>添加第一个客户</span>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                        <c:if test="${not empty customerList}">
                            <c:forEach items="${customerList}" var="customer">
                                <tr>
                                    <td>${customer.id}</td>
                                    <td>${customer.name}</td>
                                    <td>${customer.phone}</td>
                                    <td>${customer.address}</td>
                                    <td>${customer.preferredBrand != null ? customer.preferredBrand : '-'}</td>
                                    <td><fmt:formatNumber value="${customer.creditLimit}" type="currency" currencySymbol="¥"/></td>
                                    <td>
                                        <c:if test="${customer.status == 1}">
                                            <span class="status-badge active">启用</span>
                                        </c:if>
                                        <c:if test="${customer.status == 0}">
                                            <span class="status-badge inactive">禁用</span>
                                        </c:if>
                                    </td>
                                    <td>
                                        <div class="action-buttons">
                                            <a href="${pageContext.request.contextPath}/customer/detail/${customer.id}" class="action-btn view">查看</a>
                                            <a href="${pageContext.request.contextPath}/customer/edit/${customer.id}" class="action-btn edit">编辑</a>
                                            <a href="${pageContext.request.contextPath}/customer/delete/${customer.id}" class="action-btn delete" onclick="return confirm('确定要删除该客户吗？')">删除</a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>