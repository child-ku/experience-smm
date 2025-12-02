<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>订单管理</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .container {
            padding: 20px;
        }
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        .page-header h2 {
            color: #333;
            font-weight: normal;
        }
        .btn-add {
            background-color: #28a745;
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 4px;
        }
        .btn-add:hover {
            background-color: #218838;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
        }
        .table tr:hover {
            background-color: #f8f9fa;
        }
        .btn-action {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            border-radius: 3px;
            margin-right: 5px;
            font-size: 14px;
        }
        .btn-view {
            background-color: #17a2b8;
        }
        .btn-view:hover {
            background-color: #138496;
        }
        .btn-edit {
            background-color: #ffc107;
            color: #212529;
        }
        .btn-edit:hover {
            background-color: #e0a800;
        }
        .btn-delete {
            background-color: #dc3545;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }
        .btn-status {
            background-color: #007bff;
        }
        .btn-status:hover {
            background-color: #0056b3;
        }
        .status-pending {
            color: #ffc107;
            font-weight: bold;
        }
        .status-delivering {
            color: #007bff;
            font-weight: bold;
        }
        .status-completed {
            color: #28a745;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h2>订单管理</h2>
            <a href="/order/add" class="btn-add">添加订单</a>
        </div>
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>客户</th>
                    <th>品牌</th>
                    <th>数量</th>
                    <th>金额</th>
                    <th>状态</th>
                    <th>退瓶数量</th>
                    <th>换瓶数量</th>
                    <th>创建时间</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${orders}" var="order">
                    <tr>
                        <td>${order.id}</td>
                        <td>${order.customer.name}</td>
                        <td>${order.brand}</td>
                        <td>${order.quantity}</td>
                        <td>${order.amount}</td>
                        <td>
                            <c:choose>
                                <c:when test="${order.status == 'PENDING'}">
                                    <span class="status-pending">待配送</span>
                                    <a href="/order/updateStatus/${order.id}/DELIVERING" class="btn-action btn-status">开始配送</a>
                                </c:when>
                                <c:when test="${order.status == 'DELIVERING'}">
                                    <span class="status-delivering">配送中</span>
                                    <a href="/order/updateStatus/${order.id}/COMPLETED" class="btn-action btn-status">完成配送</a>
                                </c:when>
                                <c:when test="${order.status == 'COMPLETED'}">
                                    <span class="status-completed">已完成</span>
                                </c:when>
                            </c:choose>
                        </td>
                        <td>${order.returnBottles}</td>
                        <td>${order.exchangeBottles}</td>
                        <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                        <td>
                            <a href="/order/view/${order.id}" class="btn-action btn-view">查看</a>
                            <a href="/order/edit/${order.id}" class="btn-action btn-edit">编辑</a>
                            <a href="/order/delete/${order.id}" class="btn-action btn-delete" onclick="return confirm('确定要删除该订单吗？')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
