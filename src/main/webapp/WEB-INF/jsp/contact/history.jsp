<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>职位变更历史</title>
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
            max-width: 800px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        .card-header h2 {
            color: #333;
            font-size: 20px;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            transition: all 0.3s;
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #5a6268;
        }

        .contact-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }

        .contact-info h4 {
            color: #333;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .contact-info p {
            color: #666;
            font-size: 14px;
            margin: 5px 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background: #f8f9fa;
            color: #333;
            font-weight: 600;
        }

        tr:hover {
            background: #f8f9fa;
        }

        .change-type {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
            display: inline-block;
        }

        .change-type-promotion {
            background: #d3f9d8;
            color: #2b8a3e;
        }

        .change-type-demotion {
            background: #ffe3e3;
            color: #c92a2a;
        }

        .change-type-transfer {
            background: #e7f5ff;
            color: #1864ab;
        }

        .change-type-other {
            background: #f8f9fa;
            color: #495057;
        }

        .empty-state {
            text-align: center;
            padding: 40px;
            color: #999;
        }

        @media (max-width: 768px) {
            .card-header {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }

            table {
                font-size: 14px;
            }

            th, td {
                padding: 8px;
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
                <li><a href="${pageContext.request.contextPath}/index">首页</a></li>
                <li><a href="${pageContext.request.contextPath}/customer/list" class="active">客户管理</a></li>
            </ul>
        </div>
    </div>

    <div class="container">
        <div class="card">
            <div class="card-header">
                <h2>职位变更历史</h2>
                <a href="${pageContext.request.contextPath}/customer/view/${contact.customer.id}" class="btn btn-secondary">返回客户详情</a>
            </div>

            <div class="contact-info">
                <h4>联系人信息</h4>
                <p><strong>姓名:</strong> ${contact.name} | <strong>当前职位:</strong> ${contact.position}</p>
                <p><strong>所属客户:</strong> ${contact.customer.customerName}</p>
                <p><strong>联系电话:</strong> ${contact.phone} | <strong>邮箱:</strong> ${contact.email}</p>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>变更时间</th>
                        <th>变更类型</th>
                        <th>原职位</th>
                        <th>新职位</th>
                        <th>变更原因</th>
                        <th>操作人</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty positionHistories}">
                        <tr>
                            <td colspan="6" class="empty-state">
                                暂无职位变更记录
                            </td>
                        </tr>
                    </c:if>
                    <c:if test="${not empty positionHistories}">
                        <c:forEach items="${positionHistories}" var="history">
                            <tr>
                                <td>
                                    <fmt:formatDate value="${history.changeTime}" pattern="yyyy-MM-dd HH:mm:ss" />
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${history.changeType == '升职'}">
                                            <span class="change-type change-type-promotion">${history.changeType}</span>
                                        </c:when>
                                        <c:when test="${history.changeType == '降职'}">
                                            <span class="change-type change-type-demotion">${history.changeType}</span>
                                        </c:when>
                                        <c:when test="${history.changeType == '调动'}">
                                            <span class="change-type change-type-transfer">${history.changeType}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="change-type change-type-other">${history.changeType}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>${history.oldPosition}</td>
                                <td>${history.newPosition}</td>
                                <td>${history.changeReason}</td>
                                <td>${history.operator}</td>
                            </tr>
                        </c:forEach>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
