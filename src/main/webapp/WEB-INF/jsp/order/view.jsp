<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>查看订单</title>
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
            max-width: 600px;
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
        .order-info {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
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
            <h2>订单详情：#${order.id}</h2>
            <a href="/order/list" class="btn-back">返回列表</a>
        </div>
        <div class="order-info">
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">客户：</span>
                    <span class="info-value">${order.customer.name} - ${order.customer.phone}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">品牌：</span>
                    <span class="info-value">${order.brand}</span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">数量：</span>
                    <span class="info-value">${order.quantity}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">金额：</span>
                    <span class="info-value">${order.amount}</span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">状态：</span>
                    <span class="info-value">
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
                    </span>
                </div>
                <div class="info-item">
                    <span class="info-label">创建时间：</span>
                    <span class="info-value"><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item">
                    <span class="info-label">退瓶数量：</span>
                    <span class="info-value">${order.returnBottles}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">换瓶数量：</span>
                    <span class="info-value">${order.exchangeBottles}</span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-item full-width">
                    <span class="info-label">订单备注：</span>
                    <span class="info-value">${order.orderNotes}</span>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
