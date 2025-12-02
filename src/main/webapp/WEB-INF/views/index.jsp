<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>瓶装水订单管理系统 - 首页</title>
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
            margin-bottom: 30px;
        }

        .content-header h2 {
            color: #333;
            font-size: 28px;
            margin-bottom: 10px;
        }

        .content-header p {
            color: #666;
            font-size: 16px;
        }

        /* 统计卡片样式 */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }

        .stat-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .stat-card-title {
            color: #666;
            font-size: 14px;
            font-weight: 500;
        }

        .stat-card-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .stat-card-icon.blue {
            background: rgba(102, 126, 234, 0.1);
            color: #667eea;
        }

        .stat-card-icon.green {
            background: rgba(46, 213, 115, 0.1);
            color: #2ed573;
        }

        .stat-card-icon.orange {
            background: rgba(255, 159, 64, 0.1);
            color: #ff9f40;
        }

        .stat-card-icon.red {
            background: rgba(231, 76, 60, 0.1);
            color: #e74c3c;
        }

        .stat-card-value {
            color: #333;
            font-size: 28px;
            font-weight: 600;
        }

        /* 最近订单样式 */
        .recent-orders {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .recent-orders-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .recent-orders-header h3 {
            color: #333;
            font-size: 20px;
            font-weight: 600;
        }

        .view-all-btn {
            color: #667eea;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .view-all-btn:hover {
            color: #764ba2;
        }

        .orders-table {
            width: 100%;
            border-collapse: collapse;
        }

        .orders-table th {
            background: #f5f7fa;
            color: #666;
            padding: 12px 15px;
            text-align: left;
            font-weight: 500;
            font-size: 14px;
        }

        .orders-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
        }

        .orders-table tbody tr:hover {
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
            background: #cfe2ff;
            color: #084298;
        }

        .status-badge.completed {
            background: #d1e7dd;
            color: #0f5132;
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

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .orders-table {
                font-size: 12px;
            }

            .orders-table th,
            .orders-table td {
                padding: 8px 10px;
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
            <a href="${pageContext.request.contextPath}/index" class="menu-item active">
                <span class="menu-icon">📊</span>
                <span>系统概览</span>
            </a>
            <a href="${pageContext.request.contextPath}/customer/list" class="menu-item">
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
                <h2>欢迎回来，${currentUser.realName != null ? currentUser.realName : currentUser.username}！</h2>
                <p>这是您的系统概览，包含最新的业务数据和待处理事项。</p>
            </div>

            <!-- 统计卡片 -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-card-header">
                        <span class="stat-card-title">总客户数</span>
                        <div class="stat-card-icon blue">👥</div>
                    </div>
                    <div class="stat-card-value">0</div>
                </div>

                <div class="stat-card">
                    <div class="stat-card-header">
                        <span class="stat-card-title">总订单数</span>
                        <div class="stat-card-icon green">📝</div>
                    </div>
                    <div class="stat-card-value">0</div>
                </div>

                <div class="stat-card">
                    <div class="stat-card-header">
                        <span class="stat-card-title">待配送订单</span>
                        <div class="stat-card-icon orange">⏳</div>
                    </div>
                    <div class="stat-card-value">0</div>
                </div>

                <div class="stat-card">
                    <div class="stat-card-header">
                        <span class="stat-card-title">今日完成订单</span>
                        <div class="stat-card-icon red">✅</div>
                    </div>
                    <div class="stat-card-value">0</div>
                </div>
            </div>

            <!-- 最近订单 -->
            <div class="recent-orders">
                <div class="recent-orders-header">
                    <h3>最近订单</h3>
                    <a href="${pageContext.request.contextPath}/order/list" class="view-all-btn">查看全部 →</a>
                </div>

                <table class="orders-table">
                    <thead>
                        <tr>
                            <th>订单编号</th>
                            <th>客户名称</th>
                            <th>订购数量</th>
                            <th>订单状态</th>
                            <th>创建时间</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td colspan="5" style="text-align: center; color: #999; padding: 20px;">暂无订单数据</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>