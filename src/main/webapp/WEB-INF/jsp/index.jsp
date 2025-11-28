<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ESMM CRM - 首页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 24px;
        }

        .user-info {
            display: flex;
            align-items: center;
        }

        .user-info span {
            margin-right: 20px;
        }

        .user-info a {
            color: white;
            text-decoration: none;
            padding: 5px 15px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 3px;
            transition: background 0.3s;
        }

        .user-info a:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .nav {
            background: white;
            border-bottom: 1px solid #eee;
        }

        .nav-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .nav ul {
            list-style: none;
            display: flex;
        }

        .nav li {
            margin-right: 10px;
        }

        .nav a {
            display: block;
            padding: 15px 20px;
            color: #333;
            text-decoration: none;
            transition: background 0.3s;
        }

        .nav a:hover, .nav a.active {
            background: #f8f9fa;
            color: #667eea;
        }

        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .dashboard {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .card h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 18px;
        }

        .birthday-list {
            list-style: none;
        }

        .birthday-item {
            padding: 10px 0;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .birthday-item:last-child {
            border-bottom: none;
        }

        .birthday-info {
            display: flex;
            flex-direction: column;
        }

        .birthday-name {
            font-weight: 500;
            color: #333;
        }

        .birthday-date {
            color: #666;
            font-size: 14px;
        }

        .birthday-company {
            color: #999;
            font-size: 12px;
        }

        .birthday-icon {
            color: #ff6b6b;
            font-size: 20px;
        }

        .welcome {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 8px;
            padding: 30px;
            margin-bottom: 30px;
            text-align: center;
        }

        .welcome h2 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .welcome p {
            font-size: 16px;
            opacity: 0.9;
        }

        @media (max-width: 768px) {
            .dashboard {
                grid-template-columns: 1fr;
            }

            .header-content {
                flex-direction: column;
                gap: 10px;
            }

            .nav ul {
                flex-wrap: wrap;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <h1>ESMM 客户关系管理系统</h1>
            <div class="user-info">
                <span>欢迎, ${subject.principal.realName}</span>
                <a href="${pageContext.request.contextPath}/logout">退出登录</a>
            </div>
        </div>
    </div>

    <div class="nav">
        <div class="nav-content">
            <ul>
                <li><a href="${pageContext.request.contextPath}/index" class="active">首页</a></li>
                <li><a href="${pageContext.request.contextPath}/customer/list">客户管理</a></li>
            </ul>
        </div>
    </div>

    <div class="container">
        <div class="welcome">
            <h2>欢迎使用 ESMM CRM 系统</h2>
            <p>高效管理客户关系，提升业务效率</p>
        </div>

        <div class="dashboard">
            <div class="card">
                <h3>近期生日提醒</h3>
                <c:if test="${empty upcomingBirthdays}">
                    <p style="color: #999; text-align: center; padding: 20px;">暂无近期生日提醒</p>
                </c:if>
                <c:if test="${not empty upcomingBirthdays}">
                    <ul class="birthday-list">
                        <c:forEach items="${upcomingBirthdays}" var="contact">
                            <li class="birthday-item">
                                <div class="birthday-info">
                                    <span class="birthday-name">${contact.name}</span>
                                    <span class="birthday-date">
                                        <fmt:formatDate value="${contact.birthday}" pattern="MM月dd日" />
                                        (${contact.position})
                                    </span>
                                    <span class="birthday-company">${contact.customer.customerName}</span>
                                </div>
                                <div class="birthday-icon">🎂</div>
                            </li>
                        </c:forEach>
                    </ul>
                </c:if>
            </div>

            <div class="card">
                <h3>系统功能</h3>
                <ul style="list-style: none; padding: 0;">
                    <li style="padding: 10px 0; border-bottom: 1px solid #eee;">
                        <strong>客户管理</strong>
                        <p style="margin: 5px 0 0 0; color: #666; font-size: 14px;">
                            创建、编辑、删除客户信息，支持多维度分类和查重
                        </p>
                    </li>
                    <li style="padding: 10px 0; border-bottom: 1px solid #eee;">
                        <strong>联系人管理</strong>
                        <p style="margin: 5px 0 0 0; color: #666; font-size: 14px;">
                            维护客户联系人信息，生日提醒和职位变更记录
                        </p>
                    </li>
                    <li style="padding: 10px 0;">
                        <strong>信息完善度</strong>
                        <p style="margin: 5px 0 0 0; color: #666; font-size: 14px;">
                            自动评估客户信息完整度，提升数据质量
                        </p>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</body>
</html>
