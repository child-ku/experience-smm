<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>危化品管理系统 - 危化品列表</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #333;
            color: white;
            padding: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 20px;
        }
        .header a {
            color: white;
            text-decoration: none;
        }
        .nav {
            background-color: #f0f0f0;
            padding: 10px;
        }
        .nav ul {
            list-style-type: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        .nav li {
            margin-right: 20px;
        }
        .nav a {
            text-decoration: none;
            color: #333;
        }
        .nav a:hover {
            color: #4CAF50;
        }
        .content {
            padding: 20px;
        }
        .page-title {
            margin-bottom: 20px;
            color: #333;
        }
        .action-bar {
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .add-btn {
            background-color: #4CAF50;
            color: white;
            padding: 8px 16px;
            text-decoration: none;
            border-radius: 4px;
        }
        .add-btn:hover {
            background-color: #45a049;
        }
        .search-box {
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .search-btn {
            background-color: #2196F3;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .search-btn:hover {
            background-color: #1976D2;
        }
        .chemical-table {
            width: 100%;
            border-collapse: collapse;
        }
        .chemical-table th, .chemical-table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        .chemical-table th {
            background-color: #f2f2f2;
            color: #333;
        }
        .chemical-table tr:hover {
            background-color: #f5f5f5;
        }
        .action-links a {
            margin-right: 10px;
            text-decoration: none;
            color: #2196F3;
        }
        .action-links a:hover {
            color: #1976D2;
        }
        .delete-link {
            color: #f44336 !important;
        }
        .delete-link:hover {
            color: #d32f2f !important;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>危化品管理系统</h1>
        <div>
            <span>欢迎, ${sessionScope.user}</span>
            <a href="/hazard/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <ul>
            <li><a href="/hazard/index">首页</a></li>
            <li><a href="/hazard/chemical/list">危化品管理</a></li>
            <li><a href="/hazard/purchase/list">采购管理</a></li>
            <li><a href="/hazard/inventory/list">库存管理</a></li>
            <li><a href="/hazard/supplier/list">供应商管理</a></li>
        </ul>
    </div>
    <div class="content">
        <h2 class="page-title">危化品列表</h2>
        <div class="action-bar">
            <a href="/hazard/chemical/add" class="add-btn">添加危化品</a>
            <div>
                <input type="text" class="search-box" placeholder="搜索危化品...">
                <button class="search-btn">搜索</button>
            </div>
        </div>
        <table class="chemical-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>CAS号</th>
                    <th>中文名称</th>
                    <th>英文名称</th>
                    <th>分子式</th>
                    <th>危险性分类</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${chemicals}" var="chemical">
                    <tr>
                        <td>${chemical.id}</td>
                        <td>${chemical.casNumber}</td>
                        <td>${chemical.chineseName}</td>
                        <td>${chemical.englishName}</td>
                        <td>${chemical.molecularFormula}</td>
                        <td>${chemical.hazardCategory}</td>
                        <td class="action-links">
                            <a href="/hazard/chemical/view/${chemical.id}">查看</a>
                            <a href="/hazard/chemical/edit/${chemical.id}">编辑</a>
                            <a href="/hazard/chemical/delete/${chemical.id}" class="delete-link" onclick="return confirm('确定要删除该危化品吗?')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
