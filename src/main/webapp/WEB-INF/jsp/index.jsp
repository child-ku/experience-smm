<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="shiro" uri="http://shiro.apache.org/tags" %>
<html>
<head>
    <title>瓶装水订单管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .header {
            background-color: #007bff;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            font-size: 24px;
            font-weight: normal;
        }
        .user-info {
            display: flex;
            align-items: center;
        }
        .user-info span {
            margin-right: 15px;
        }
        .user-info a {
            color: white;
            text-decoration: none;
            background-color: rgba(255,255,255,0.2);
            padding: 5px 10px;
            border-radius: 4px;
        }
        .user-info a:hover {
            background-color: rgba(255,255,255,0.3);
        }
        .nav {
            background-color: #343a40;
            padding: 0 20px;
        }
        .nav ul {
            list-style: none;
            display: flex;
        }
        .nav ul li {
            margin-right: 20px;
        }
        .nav ul li a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 15px 0;
        }
        .nav ul li a:hover {
            color: #007bff;
        }
        .content {
            padding: 20px;
        }
        .welcome-card {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .welcome-card h2 {
            margin-bottom: 15px;
            color: #333;
        }
        .welcome-card p {
            color: #666;
            line-height: 1.6;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>瓶装水订单管理系统</h1>
        <div class="user-info">
            <span><shiro:principal/></span>
            <a href="/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <ul>
            <li><a href="/index">首页</a></li>
            <li><a href="/customer/list">客户管理</a></li>
            <li><a href="/order/list">订单管理</a></li>
        </ul>
    </div>
    <div class="content">
        <div class="welcome-card">
            <h2>欢迎使用瓶装水订单管理系统</h2>
            <p>本系统用于管理瓶装水客户信息和订单记录，支持电话接单和自助下单功能，可跟踪订单状态，记录退瓶换瓶信息。</p>
        </div>
    </div>
</body>
</html>
