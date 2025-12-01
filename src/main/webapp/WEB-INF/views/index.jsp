<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>ESMM-14 首页</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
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
            display: flex;
            align-items: center;
        }
        .header .user-info span {
            margin-right: 15px;
        }
        .header .user-info a {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            background-color: #dc3545;
            border-radius: 3px;
        }
        .header .user-info a:hover {
            background-color: #c82333;
        }
        .sidebar {
            width: 200px;
            background-color: #343a40;
            color: white;
            height: calc(100vh - 60px);
            float: left;
            padding-top: 20px;
        }
        .sidebar ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .sidebar ul li {
            padding: 10px 20px;
        }
        .sidebar ul li a {
            color: white;
            text-decoration: none;
            display: block;
        }
        .sidebar ul li a:hover {
            background-color: #495057;
        }
        .content {
            margin-left: 200px;
            padding: 20px;
        }
        .welcome {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>ESMM-14 古籍数字化系统</h1>
        <div class="user-info">
            <span>欢迎您，${user.realName}（${user.role}）</span>
            <a href="${pageContext.request.contextPath}/logout">退出登录</a>
        </div>
    </div>
    <div class="sidebar">
        <ul>
            <li><a href="${pageContext.request.contextPath}/index">首页</a></li>
            <li><a href="${pageContext.request.contextPath}/ancient-book/list">古籍档案管理</a></li>
            <li><a href="#">数字化采集管理</a></li>
            <li><a href="#">系统管理</a></li>
        </ul>
    </div>
    <div class="content">
        <div class="welcome">
            <h2>欢迎使用 ESMM-14 古籍数字化系统</h2>
            <p>本系统为古籍档案数字化管理提供完整的解决方案，包括古籍档案管理、数字化采集管理等功能。</p>
        </div>
    </div>
</body>
</html>
