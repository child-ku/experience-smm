<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="shiro" uri="http://shiro.apache.org/tags" %>
<html>
<head>
    <title>员工考勤系统 - 首页</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #343a40;
            color: #fff;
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
            color: #fff;
            text-decoration: none;
            margin-left: 15px;
        }
        .header .user-info a:hover {
            text-decoration: underline;
        }
        .content {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .welcome-message {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        .function-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        .function-card {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        .function-card h3 {
            margin-top: 0;
            color: #333;
        }
        .function-card a {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background-color: #007bff;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }
        .function-card a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>员工考勤系统</h1>
        <div class="user-info">
            欢迎, <shiro:principal/> | <a href="/logout">退出登录</a>
        </div>
    </div>

    <div class="content">
        <div class="welcome-message">
            <h2>欢迎使用员工考勤系统</h2>
            <p>请根据您的角色选择相应的功能</p>
        </div>

        <div class="function-cards">
            <shiro:hasRole name="admin">
                <div class="function-card">
                    <h3>用户管理</h3>
                    <p>管理公司员工信息</p>
                    <a href="/admin/users">进入管理</a>
                </div>
            </shiro:hasRole>

            <shiro:hasRole name="hr">
                <div class="function-card">
                    <h3>考勤管理</h3>
                    <p>管理员工考勤记录</p>
                    <a href="/hr/attendances">进入管理</a>
                </div>
            </shiro:hasRole>

            <shiro:hasRole name="employee">
                <div class="function-card">
                    <h3>我的考勤</h3>
                    <p>查看自己的考勤记录</p>
                    <a href="/employee/attendances">查看记录</a>
                </div>
            </shiro:hasRole>
        </div>
    </div>
</body>
</html>