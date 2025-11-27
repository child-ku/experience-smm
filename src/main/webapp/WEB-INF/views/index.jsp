<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同管理系统 - 首页</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
        }
        .header {
            background-color: #428bca;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .user-info {
            display: flex;
            align-items: center;
        }
        .user-info span {
            margin-right: 15px;
        }
        .logout-btn {
            background-color: #d9534f;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
        }
        .main-content {
            padding: 20px;
        }
        .welcome-message {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        .quick-links {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }
        .link-card {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 200px;
            text-align: center;
            text-decoration: none;
            color: #333;
            transition: transform 0.2s;
        }
        .link-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        .link-card h3 {
            color: #428bca;
        }
        .stats {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 20px;
        }
        .stat-card {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 200px;
            text-align: center;
        }
        .stat-card .stat-number {
            font-size: 36px;
            font-weight: bold;
            color: #428bca;
        }
        .stat-card .stat-label {
            color: #666;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>合同管理系统</h1>
        <div class="user-info">
            <span>欢迎，${user.name}（${user.department}）</span>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">退出登录</a>
        </div>
    </div>
    <div class="main-content">
        <div class="welcome-message">
            <h2>欢迎使用合同管理系统</h2>
            <p>请选择您要进行的操作：</p>
        </div>
        <div class="stats">
            <div class="stat-card">
                <div class="stat-number">12</div>
                <div class="stat-label">总合同数</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">3</div>
                <div class="stat-label">待审批</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">8</div>
                <div class="stat-label">执行中</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">1</div>
                <div class="stat-label">已过期</div>
            </div>
        </div>
        <div class="quick-links">
            <a href="${pageContext.request.contextPath}/contract/list" class="link-card">
                <h3>合同列表</h3>
                <p>查看和管理所有合同</p>
            </a>
            <c:if test="${subject.hasPermission('contract:add')}">
                <a href="${pageContext.request.contextPath}/contract/add" class="link-card">
                    <h3>新建合同</h3>
                    <p>创建新的合同记录</p>
                </a>
            </c:if>
            <c:if test="${subject.hasPermission('contract:approve')}">
                <a href="${pageContext.request.contextPath}/contract/list" class="link-card">
                    <h3>合同审批</h3>
                    <p>审批待处理的合同</p>
                </a>
            </c:if>
        </div>
    </div>
</body>
</html>