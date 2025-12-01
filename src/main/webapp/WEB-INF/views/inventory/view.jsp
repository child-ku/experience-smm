<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>危化品管理系统 - 库存详情</title>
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
        .detail-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            max-width: 600px;
        }
        .detail-item {
            margin-bottom: 15px;
        }
        .detail-label {
            font-weight: bold;
            color: #555;
            display: inline-block;
            width: 150px;
        }
        .detail-value {
            display: inline-block;
        }
        .status-tag {
            padding: 4px 8px;
            border-radius: 4px;
            color: white;
            font-size: 12px;
        }
        .status-in-stock {
            background-color: #28a745;
        }
        .status-out-stock {
            background-color: #dc3545;
        }
        .status-expired {
            background-color: #ffc107;
            color: #333;
        }
        .back-btn {
            margin-top: 20px;
            padding: 8px 16px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        .back-btn:hover {
            background-color: #545b62;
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
        <h2>库存详情</h2>
        <div class="detail-container">
            <div class="detail-item">
                <span class="detail-label">ID：</span>
                <span class="detail-value">${inventory.id}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">化学品：</span>
                <span class="detail-value">${inventory.chemical.chineseName} (${inventory.chemical.casNumber})</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">供应商：</span>
                <span class="detail-value">${inventory.supplier.name}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">采购申请：</span>
                <span class="detail-value">${inventory.purchaseApplication != null ? inventory.purchaseApplication.id : '无'}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">批次号：</span>
                <span class="detail-value">${inventory.batchNumber}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">数量：</span>
                <span class="detail-value">${inventory.quantity} ${inventory.unit}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">有效期：</span>
                <span class="detail-value"><fmt:formatDate value='${inventory.expiryDate}' pattern='yyyy-MM-dd' /></span>
            </div>
            <div class="detail-item">
                <span class="detail-label">入库时间：</span>
                <span class="detail-value"><fmt:formatDate value='${inventory.warehousingTime}' pattern='yyyy-MM-dd HH:mm:ss' /></span>
            </div>
            <div class="detail-item">
                <span class="detail-label">存储位置：</span>
                <span class="detail-value">${inventory.storageLocation}</span>
            </div>
            <div class="detail-item">
                <span class="detail-label">状态：</span>
                <span class="detail-value">
                    <c:choose>
                        <c:when test="${inventory.status == '在库'}">
                            <span class="status-tag status-in-stock">在库</span>
                        </c:when>
                        <c:when test="${inventory.status == '出库'}">
                            <span class="status-tag status-out-stock">出库</span>
                        </c:when>
                        <c:when test="${inventory.status == '过期'}">
                            <span class="status-tag status-expired">过期</span>
                        </c:when>
                    </c:choose>
                </span>
            </div>
            <div class="detail-item">
                <span class="detail-label">备注：</span>
                <span class="detail-value">${inventory.remarks != null ? inventory.remarks : '无'}</span>
            </div>
            <a href="/chemical-management/inventory/list" class="back-btn">返回列表</a>
        </div>
    </div>
</body>
</html>
