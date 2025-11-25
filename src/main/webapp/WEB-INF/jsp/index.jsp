<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>员工考勤系统 - 首页</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f0f0f0;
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
            background-color: #0056b3;
            padding: 5px 10px;
            border-radius: 3px;
        }
        .header a:hover {
            background-color: #004085;
        }
        .content {
            padding: 20px;
        }
        .welcome-message {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }
        .menu {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }
        .menu-item {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 200px;
            text-align: center;
            text-decoration: none;
            color: #333;
            transition: transform 0.3s;
        }
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .menu-item h3 {
            margin-top: 0;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>员工考勤系统</h1>
        <a href="${pageContext.request.contextPath}/logout">退出登录</a>
    </div>
    <div class="content">
        <div class="welcome-message">
            <h2>欢迎使用员工考勤系统</h2>
            <p>请根据您的角色选择相应的功能</p>
        </div>
        <div class="menu">
            <c:if test="${subject.hasRole('admin')}">
                <a href="${pageContext.request.contextPath}/admin/users" class="menu-item">
                    <h3>员工管理</h3>
                    <p>管理公司员工信息</p>
                </a>
            </c:if>
            <c:if test="${subject.hasRole('hr')}">
                <a href="${pageContext.request.contextPath}/hr/attendances" class="menu-item">
                    <h3>考勤管理</h3>
                    <p>管理员工考勤记录</p>
                </a>
            </c:if>
            <c:if test="${subject.hasRole('employee')}">
                <a href="${pageContext.request.contextPath}/employee/attendances" class="menu-item">
                    <h3>我的考勤</h3>
                    <p>查看个人考勤记录</p>
                </a>
            </c:if>
        </div>
    </div>
</body>
</html>