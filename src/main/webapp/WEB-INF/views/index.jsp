<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
        }
        .header {
            background-color: #333;
            color: #fff;
            padding: 10px;
            text-align: center;
        }
        .nav {
            background-color: #f0f0f0;
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .nav a {
            margin-right: 20px;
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
            font-size: 18px;
            margin-bottom: 20px;
        }
        .menu {
            display: flex;
            flex-wrap: wrap;
        }
        .menu-item {
            width: 200px;
            height: 150px;
            background-color: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin: 10px;
            padding: 15px;
            text-align: center;
            text-decoration: none;
            color: #333;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }
        .menu-item:hover {
            background-color: #e9e9e9;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>合同管理系统</h1>
    </div>
    <div class="nav">
        <a href="${pageContext.request.contextPath}/index">首页</a>
        <a href="${pageContext.request.contextPath}/contract/list">合同管理</a>
        <a href="${pageContext.request.contextPath}/logout">退出登录</a>
    </div>
    <div class="content">
        <div class="welcome">
            欢迎使用合同管理系统！
        </div>
        <div class="menu">
            <a href="${pageContext.request.contextPath}/contract/list" class="menu-item">
                合同列表
            </a>
            <a href="${pageContext.request.contextPath}/contract/add" class="menu-item">
                新建合同
            </a>
        </div>
    </div>
</body>
</html>