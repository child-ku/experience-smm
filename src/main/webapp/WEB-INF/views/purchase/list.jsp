<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>危化品管理系统 - 采购申请列表</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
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
            font-size: 16px;
        }
        .header .user-info a {
            color: #ffc107;
            text-decoration: none;
            margin-left: 10px;
        }
        .nav {
            background-color: #007bff;
            color: white;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 5px 10px;
            border-radius: 3px;
        }
        .nav a:hover {
            background-color: #0056b3;
        }
        .content {
            padding: 20px;
        }
        .content h2 {
            margin-top: 0;
            color: #333;
        }
        .add-btn {
            padding: 8px 16px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 20px;
            display: inline-block;
        }
        .add-btn:hover {
            background-color: #218838;
        }
        .table-container {
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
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
            font-weight: bold;
            color: #333;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .action-links a {
            margin-right: 10px;
            padding: 5px 10px;
            border-radius: 3px;
            text-decoration: none;
        }
        .edit-link {
            background-color: #ffc107;
            color: #333;
        }
        .edit-link:hover {
            background-color: #e0a800;
        }
        .delete-link {
            background-color: #dc3545;
            color: white;
        }
        .delete-link:hover {
            background-color: #c82333;
        }
        .approve-link {
            background-color: #28a745;
            color: white;
        }
        .approve-link:hover {
            background-color: #218838;
        }
        .reject-link {
            background-color: #dc3545;
            color: white;
        }
        .reject-link:hover {
            background-color: #c82333;
        }
        .status-pending {
            color: #ffc107;
            font-weight: bold;
        }
        .status-approved {
            color: #28a745;
            font-weight: bold;
        }
        .status-rejected {
            color: #dc3545;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>危化品管理系统</h1>
        <div class="user-info">
            欢迎, ${sessionScope.user} (${sessionScope.role}) | <a href="/chemical-management/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <a href="/chemical-management/index">首页</a>
        <a href="/chemical-management/chemical/list">危化品管理</a>
        <a href="/chemical-management/supplier/list">供应商管理</a>
        <a href="/chemical-management/purchase/list">采购申请管理</a>
        <a href="/chemical-management/inventory/list">库存管理</a>
    </div>
    <div class="content">
        <h2>采购申请列表</h2>
        <a href="/chemical-management/purchase/add" class="add-btn">添加采购申请</a>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>化学品</th>
                        <th>供应商</th>
                        <th>申请数量</th>
                        <th>申请人</th>
                        <th>申请日期</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${purchaseApplications}" var="purchase">
                        <tr>
                            <td>${purchase.id}</td>
                            <td>${purchase.chemical.chineseName}</td>
                            <td>${purchase.supplier.name}</td>
                            <td>${purchase.quantity} ${purchase.unit}</td>
                            <td>${purchase.applicant}</td>
                            <td><fmt:formatDate value="${purchase.applicationDate}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                            <td>
                                <c:if test="${purchase.status == '待审批'}">
                                    <span class="status-pending">待审批</span>
                                </c:if>
                                <c:if test="${purchase.status == '已批准'}">
                                    <span class="status-approved">已批准</span>
                                </c:if>
                                <c:if test="${purchase.status == '已拒绝'}">
                                    <span class="status-rejected">已拒绝</span>
                                </c:if>
                            </td>
                            <td class="action-links">
                                <a href="/chemical-management/purchase/edit/${purchase.id}" class="edit-link">编辑</a>
                                <a href="/chemical-management/purchase/delete/${purchase.id}" class="delete-link" onclick="return confirm('确定要删除这个采购申请吗？')">删除</a>
                                <c:if test="${purchase.status == '待审批'}">
                                    <a href="/chemical-management/purchase/approve/${purchase.id}" class="approve-link">批准</a>
                                    <a href="/chemical-management/purchase/reject/${purchase.id}" class="reject-link">拒绝</a>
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
