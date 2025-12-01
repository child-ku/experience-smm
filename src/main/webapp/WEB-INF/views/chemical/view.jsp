<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>危化品管理系统 - 查看危化品</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #343a40;
            color: white;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .header .user-info {
            font-size: 16px;
        }
        .header .user-info a {
            color: #ffc107;
            text-decoration: none;
            margin-left: 10px;
        }
        .nav {
            background-color: #007bff;
            color: white;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 5px 10px;
            border-radius: 3px;
        }
        .nav a:hover {
            background-color: #0056b3;
        }
        .content {
            padding: 20px;
        }
        .content h2 {
            margin-top: 0;
            color: #333;
        }
        .detail-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            max-width: 800px;
        }
        .detail-item {
            margin-bottom: 15px;
        }
        .detail-label {
            font-weight: bold;
            color: #555;
            display: inline-block;
            width: 150px;
            vertical-align: top;
        }
        .detail-value {
            color: #333;
            display: inline-block;
            width: calc(100% - 160px);
        }
        .back-btn {
            padding: 8px 16px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 20px;
            display: inline-block;
        }
        .back-btn:hover {
            background-color: #545b62;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>危化品管理系统</h1>
        <div class="user-info">
            欢迎, ${sessionScope.user} (${sessionScope.role}) | <a href="/chemical-management/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <a href="/chemical-management/index">首页</a>
        <a href="/chemical-management/chemical/list">危化品管理</a>
        <a href="/chemical-management/supplier/list">供应商管理</a>
        <a href="/chemical-management/purchase/list">采购申请管理</a>
        <a href="/chemical-management/inventory/list">库存管理</a>
    </div>
    <div class="content">
        <h2>危化品详情</h2>
        <div class="detail-container">
            <div class="detail-item">
                <span class="detail-label">CAS号：</span>
                <span class="detail-value">${chemical.casNumber}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">中文名称：</span>
                <span class="detail-value">${chemical.chineseName}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">英文名称：</span>
                <span class="detail-value">${chemical.englishName}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">分子式：</span>
                <span class="detail-value">${chemical.molecularFormula}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">危险性分类：</span>
                <span class="detail-value">${chemical.dangerClassification}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">存储要求：</span>
                <span class="detail-value">${chemical.storageRequirements}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">应急处理预案：</span>
                <span class="detail-value">${chemical.emergencyPlan}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">MSDS版本：</span>
                <span class="detail-value">${chemical.msdsVersion}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">MSDS文件路径：</span>
                <span class="detail-value">${chemical.msdsFilePath}</span>
            </div>
            <a href="/chemical-management/chemical/list" class="back-btn">返回列表</a>
        </div>
    </div>
</body>
</html>
