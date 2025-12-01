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
        .welcome {
            text-align: center;
            margin-top: 50px;
        }
        .welcome h2 {
            color: #333;
        }
        .welcome p {
            color: #666;
            font-size: 16px;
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
        <div class="welcome">
            <h2>欢迎使用危化品管理系统</h2>
            <p>本系统提供危化品档案管理、采购管理、库存管理等功能</p>
            <p>请通过左侧导航栏访问各个功能模块</p>
        </div>
    </div>
</body>
</html>
