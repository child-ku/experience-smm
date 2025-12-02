<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>查看客户</title>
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
            max-width: 800px;
            margin: 0 auto;
        }
        .page-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .page-header h2 {
            color: #333;
            font-weight: normal;
        }
        .btn-back {
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 4px;
            font-size: 14px;
        }
        .btn-back:hover {
            background-color: #5a6268;
        }
        .customer-info {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .info-row {
            margin-bottom: 15px;
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }
        .info-item {
            width: calc(50% - 10px);
            margin-bottom: 10px;
        }
        .info-item.full-width {
            width: 100%;
        }
        .info-label {
            font-weight: bold;
            color: #666;
            margin-bottom: 5px;
            display: block;
        }
        .info-value {
            color: #333;
        }
        .orders-section {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .orders-section h3 {
            margin-bottom: 15px;
            color: #333;
            font-weight: normal;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
        }
        .table th, .table td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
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
            <h2>客户详情：${customer.name}</h2>
            <a href="/customer/list" class="btn-back">返回列表</a>
        </div>
        <div class="customer-info">
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">姓名：</span>
                    <span class="info-value">${customer.name}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">电话：</span>
                    <span class="info-value">${customer.phone}</span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">地址：</span>
                    <span class="info-value">${customer.address}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">楼层：</span>
                    <span class="info-value">${customer.floor}</span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">偏好品牌：</span>
                    <span class="info-value">${customer.preferredBrand}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">信用额度：</span>
                    <span class="info-value">${customer.creditLimit}</span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item full-width">
                    <span class="info-label">特殊要求：</span>
                    <span class="info-value">${customer.specialNotes}</span>
                </div>
            </div>
        </div>
        <div class="orders-section">
            <h3>历史订单记录</h3>
            <table class="table">
                <thead>
                    <tr>
                        <th>订单ID</th>
                        <th>品牌</th>
                        <th>数量</th>
                        <th>金额</th>
                        <th>状态</th>
                        <th>退瓶数量</th>
                        <th>换瓶数量</th>
                        <th>创建时间</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${customer.orders}" var="order">
                        <tr>
                            <td>${order.id}</td>
                            <td>${order.brand}</td>
                            <td>${order.quantity}</td>
                            <td>${order.amount}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${order.status == 'PENDING'}">
                                        <span class="status-pending">待配送</span>
                                    </c:when>
                                    <c:when test="${order.status == 'DELIVERING'}">
                                        <span class="status-delivering">配送中</span>
                                    </c:when>
                                    <c:when test="${order.status == 'COMPLETED'}">
                                        <span class="status-completed">已完成</span>
                                    </c:when>
                                </c:choose>
                            </td>
                            <td>${order.returnBottles}</td>
                            <td>${order.exchangeBottles}</td>
                            <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
