<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>培训需求管理系统 - 首页</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #007bff;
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
            font-size: 14px;
        }
        .header .user-info a {
            color: white;
            text-decoration: none;
            margin-left: 15px;
        }
        .nav {
            background-color: #343a40;
            color: white;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 5px 10px;
            border-radius: 4px;
        }
        .nav a:hover {
            background-color: #495057;
        }
        .content {
            padding: 20px;
            margin: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .welcome {
            text-align: center;
            padding: 50px;
        }
        .welcome h2 {
            color: #333;
            margin-bottom: 20px;
        }
        .welcome p {
            color: #666;
            font-size: 16px;
        }
        .features {
            display: flex;
            justify-content: space-around;
            margin-top: 50px;
        }
        .feature {
            text-align: center;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            width: 200px;
        }
        .feature h3 {
            color: #007bff;
            margin-bottom: 10px;
        }
        .feature p {
            color: #666;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>培训需求管理系统</h1>
        <div class="user-info">
            欢迎您，${currentUser.name}（${currentUser.role}）
            <a href="/training-demand-system/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <a href="/training-demand-system/index">首页</a>
        <a href="/training-demand-system/demand/submit">提交需求</a>
        <a href="/training-demand-system/demand/my">我的需求</a>
        <a href="/training-demand-system/demand/approve/list">需求审批</a>
        <a href="/training-demand-system/demand/analysis">需求分析</a>
    </div>
    <div class="content">
        <div class="welcome">
            <h2>欢迎使用培训需求管理系统</h2>
            <p>本系统为企业提供全面的培训需求管理解决方案，包括需求调研、个人需求申报、需求分析和需求审批等功能。</p>
            <div class="features">
                <div class="feature">
                    <h3>需求调研</h3>
                    <p>面向各部门收集培训需求，支持在线问卷形式</p>
                </div>
                <div class="feature">
                    <h3>个人申报</h3>
                    <p>员工根据岗位要求和个人发展提出培训需求</p>
                </div>
                <div class="feature">
                    <h3>需求分析</h3>
                    <p>系统自动统计需求数据，生成需求分析报告</p>
                </div>
                <div class="feature">
                    <h3>需求审批</h3>
                    <p>HR部门审核培训需求的合理性和必要性</p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
