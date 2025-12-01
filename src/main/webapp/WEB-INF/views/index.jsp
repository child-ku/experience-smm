<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>危化品管理系统 - 首页</title>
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
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .card h3 {
            margin-top: 0;
            color: #333;
        }
        .card p {
            color: #666;
            line-height: 1.6;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>危化品管理系统</h1>
        <div class="user-info">
            欢迎, ${user} (${role}) | <a href="/chemical-management/logout">退出登录</a>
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
        <h2>系统概览</h2>
        <div class="dashboard">
            <div class="card">
                <h3>危化品管理</h3>
                <p>管理危化品档案库，包括化学品信息、MSDS文件、存储要求和应急处理预案。</p>
                <a href="/chemical-management/chemical/list">进入管理</a>
            </div>
            <div class="card">
                <h3>采购管理</h3>
                <p>处理采购申请，包括多级审批、供应商选择和采购记录追溯。</p>
                <a href="/chemical-management/purchase/list">进入管理</a>
            </div>
            <div class="card">
                <h3>库存管理</h3>
                <p>管理危化品库存，包括入库验收、二维码生成和库存预警。</p>
                <a href="/chemical-management/inventory/list">进入管理</a>
            </div>
            <div class="card">
                <h3>供应商管理</h3>
                <p>管理合格供应商档案，确保采购渠道的合法性和可靠性。</p>
                <a href="/chemical-management/supplier/list">进入管理</a>
            </div>
        </div>
    </div>
</body>
</html>
