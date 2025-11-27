<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>领用申请列表 - 企业固定资产管理系统</title>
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
        .search-form {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .search-form select, .search-form button {
            margin-right: 10px;
            padding: 8px;
        }
        .table-container {
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f8f9fa;
        }
        .action-links a {
            margin-right: 10px;
            text-decoration: none;
            color: #007bff;
        }
        .apply-btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        .apply-btn:hover {
            background-color: #218838;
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
        <h2>领用申请列表</h2>
        <a href="/application/apply" class="apply-btn">申请领用资产</a>
        
        <div class="search-form">
            <form action="/application/list" method="get">
                <select name="status">
                    <option value="">所有状态</option>
                    <option value="pending" ${status == 'pending' ? 'selected' : ''}>待审批</option>
                    <option value="approved" ${status == 'approved' ? 'selected' : ''}>已审批</option>
                    <option value="rejected" ${status == 'rejected' ? 'selected' : ''}>已拒绝</option>
                    <option value="issued" ${status == 'issued' ? 'selected' : ''}>已发放</option>
                </select>
                <button type="submit">查询</button>
            </form>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>申请单号</th>
                        <th>资产名称</th>
                        <th>申请人</th>
                        <th>申请日期</th>
                        <th>申请原因</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${applications}" var="application">
                        <tr>
                            <td>${application.id}</td>
                            <td>${application.asset.name}</td>
                            <td>${application.applicant.realName}</td>
                            <td><fmt:formatDate value="${application.applicationDate}" pattern="yyyy-MM-dd"/></td>
                            <td>${application.reason}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${application.status == 'pending'}">待审批</c:when>
                                    <c:when test="${application.status == 'approved'}">已审批</c:when>
                                    <c:when test="${application.status == 'rejected'}">已拒绝</c:when>
                                    <c:when test="${application.status == 'issued'}">已发放</c:when>
                                </c:choose>
                            </td>
                            <td class="action-links">
                                <a href="/application/detail/${application.id}">详情</a>
                                <c:if test="${application.status == 'pending'}">
                                    <a href="/application/approve/${application.id}">审批</a>
                                </c:if>
                                <c:if test="${application.status == 'approved'}">
                                    <a href="/application/issue/${application.id}">发放</a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
