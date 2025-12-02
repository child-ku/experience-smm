<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单管理 - 瓶装水订单管理系统</title>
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
            flex-wrap: wrap;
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

        .form-group input,
        .form-group select {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            min-width: 150px;
        }

        .form-group input:focus,
        .form-group select:focus {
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

        /* 订单列表样式 */
        .order-list-container {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            overflow-x: auto;
        }

        .order-table {
            width: 100%;
            border-collapse: collapse;
        }

        .order-table th {
            background: #f5f7fa;
            color: #666;
            padding: 12px 15px;
            text-align: left;
            font-weight: 500;
            font-size: 14px;
            border-bottom: 2px solid #e9ecef;
            white-space: nowrap;
        }

        .order-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
        }

        .order-table tbody tr:hover {
            background: #f9f9f9;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-badge.pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-badge.delivering {
            background: #cce7ff;
            color: #004085;
        }

        .status-badge.completed {
            background: #d4edda;
            color: #155724;
        }

        .status-badge.cancelled {
            background: #f8d7da;
            color: #721c24;
        }

        .order-type-badge {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 8px;
            font-size: 11px;
            font-weight: 500;
            background: #e3f2fd;
            color: #1976d2;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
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

        .action-btn.status {
            background: #f3e5f5;
            color: #7b1fa2;
        }

        .action-btn.status:hover {
            background: #e1bee7;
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

            .form-group input,
            .form-group select {
                min-width: auto;
            }

            .order-list-container {
                padding: 15px;
            }

            .order-table {
                font-size: 12px;
            }

            .order-table th,
            .order-table td {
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
            <a href="${pageContext.request.contextPath}/customer/list" class="menu-item">
                <span class="menu-icon">👥</span>
                <span>客户管理</span>
            </a>
            <a href="${pageContext.request.contextPath}/order/list" class="menu-item active">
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
                <h2>订单管理</h2>
                <a href="${pageContext.request.contextPath}/order/add" class="add-btn">
                    <span>➕</span>
                    <span>电话接单</span>
                </a>
            </div>

            <!-- 搜索区域 -->
            <div class="search-container">
                <form action="${pageContext.request.contextPath}/order/list" method="get" class="search-form">
                    <div class="form-group">
                        <label for="orderNo">订单编号</label>
                        <input type="text" id="orderNo" name="orderNo" value="${orderNo != null ? orderNo : ''}" placeholder="请输入订单编号">
                    </div>
                    <div class="form-group">
                        <label for="customerName">客户姓名</label>
                        <input type="text" id="customerName" name="customerName" value="${customerName != null ? customerName : ''}" placeholder="请输入客户姓名">
                    </div>
                    <div class="form-group">
                        <label for="status">订单状态</label>
                        <select id="status" name="status">
                            <option value="">全部状态</option>
                            <option value="0" ${status != null && status == '0' ? 'selected' : ''}>待配送</option>
                            <option value="1" ${status != null && status == '1' ? 'selected' : ''}>配送中</option>
                            <option value="2" ${status != null && status == '2' ? 'selected' : ''}>已完成</option>
                            <option value="3" ${status != null && status == '3' ? 'selected' : ''}>已取消</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <button type="submit" class="search-btn">搜索</button>
                        <button type="button" class="reset-btn" onclick="window.location.href='${pageContext.request.contextPath}/order/list'">重置</button>
                    </div>
                </form>
            </div>

            <!-- 订单列表 -->
            <div class="order-list-container">
                <table class="order-table">
                    <thead>
                        <tr>
                            <th>订单编号</th>
                            <th>客户信息</th>
                            <th>订单类型</th>
                            <th>订购数量</th>
                            <th>退瓶数量</th>
                            <th>换瓶数量</th>
                            <th>总金额</th>
                            <th>订单状态</th>
                            <th>创建时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${empty orderList}">
                            <tr>
                                <td colspan="11">
                                    <div class="empty-state">
                                        <div class="empty-state-icon">📝</div>
                                        <p>暂无订单数据</p>
                                        <a href="${pageContext.request.contextPath}/order/add" class="add-btn">
                                            <span>➕</span>
                                            <span>添加第一个订单</span>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                        <c:if test="${not empty orderList}">
                            <c:forEach items="${orderList}" var="order">
                                <tr>
                                    <td>${order.orderNo}</td>
                                    <td>
                                        <div>${order.customer.name}</div>
                                        <div style="font-size: 12px; color: #999;">${order.customer.phone}</div>
                                    </td>
                                    <td>
                                        <span class="order-type-badge">
                                            <c:if test="${order.orderType == 0}">订购</c:if>
                                            <c:if test="${order.orderType == 1}">退瓶</c:if>
                                            <c:if test="${order.orderType == 2}">换瓶</c:if>
                                        </span>
                                    </td>
                                    <td>${order.purchaseQuantity}</td>
                                    <td>${order.returnQuantity}</td>
                                    <td>${order.exchangeQuantity}</td>
                                    <td><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="¥"/></td>
                                    <td>
                                        <c:if test="${order.status == 0}">
                                            <span class="status-badge pending">待配送</span>
                                        </c:if>
                                        <c:if test="${order.status == 1}">
                                            <span class="status-badge delivering">配送中</span>
                                        </c:if>
                                        <c:if test="${order.status == 2}">
                                            <span class="status-badge completed">已完成</span>
                                        </c:if>
                                        <c:if test="${order.status == 3}">
                                            <span class="status-badge cancelled">已取消</span>
                                        </c:if>
                                    </td>
                                    <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                                    <td>
                                        <div class="action-buttons">
                                            <a href="${pageContext.request.contextPath}/order/detail/${order.id}" class="action-btn view">查看</a>
                                            <a href="${pageContext.request.contextPath}/order/edit/${order.id}" class="action-btn edit">编辑</a>
                                            <a href="${pageContext.request.contextPath}/order/update-status/${order.id}" class="action-btn status">更新状态</a>
                                            <a href="${pageContext.request.contextPath}/order/delete/${order.id}" class="action-btn delete" onclick="return confirm('确定要删除该订单吗？')">删除</a>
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