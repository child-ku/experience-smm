<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>危化品管理系统 - 库存列表</title>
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
        .view-link {
            background-color: #17a2b8;
            color: white;
        }
        .view-link:hover {
            background-color: #138496;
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
        .status-in-stock {
            color: #28a745;
            font-weight: bold;
        }
        .status-out-stock {
            color: #dc3545;
            font-weight: bold;
        }
        .status-expired {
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
        <h2>库存列表</h2>
        <a href="/chemical-management/inventory/add" class="add-btn">添加库存</a>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>化学品</th>
                        <th>批次号</th>
                        <th>数量</th>
                        <th>单位</th>
                        <th>有效期</th>
                        <th>存储位置</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${inventories}" var="inventory">
                        <tr>
                            <td>${inventory.id}</td>
                            <td>${inventory.chemical.chineseName}</td>
                            <td>${inventory.batchNumber}</td>
                            <td>${inventory.quantity}</td>
                            <td>${inventory.unit}</td>
                            <td><fmt:formatDate value="${inventory.expiryDate}" pattern="yyyy-MM-dd" /></td>
                            <td>${inventory.storageLocation}</td>
                            <td>
                                <c:if test="${inventory.status == '在库'}">
                                    <span class="status-in-stock">在库</span>
                                </c:if>
                                <c:if test="${inventory.status == '出库'}">
                                    <span class="status-out-stock">出库</span>
                                </c:if>
                                <c:if test="${inventory.status == '过期'}">
                                    <span class="status-expired">过期</span>
                                </c:if>
                            </td>
                            <td class="action-links">
                                <a href="/chemical-management/inventory/view/${inventory.id}" class="view-link">查看</a>
                                <a href="/chemical-management/inventory/edit/${inventory.id}" class="edit-link">编辑</a>
                                <a href="/chemical-management/inventory/delete/${inventory.id}" class="delete-link" onclick="return confirm('确定要删除这个库存记录吗？')">删除</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
