<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>首页 - 企业固定资产管理系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .header a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
        }
        .content {
            padding: 20px;
        }
        .menu {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 20px;
        }
        .menu-item {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            text-decoration: none;
            color: #333;
            width: 200px;
            text-align: center;
        }
        .menu-item:hover {
            background-color: #e9ecef;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>企业固定资产管理系统</h1>
        <div>
            <a href="/index">首页</a>
            <a href="/asset/list">资产管理</a>
            <a href="/application/list">领用管理</a>
            <a href="/logout">退出登录</a>
        </div>
    </div>
    <div class="content">
        <h2>欢迎使用固定资产管理系统</h2>
        <div class="menu">
            <a href="/asset/list" class="menu-item">
                <h3>资产管理</h3>
                <p>查看、添加、编辑固定资产信息</p>
            </a>
            <a href="/application/list" class="menu-item">
                <h3>领用管理</h3>
                <p>申请领用、审批、发放资产</p>
            </a>
        </div>
    </div>
</body>
</html>
