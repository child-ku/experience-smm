<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>危化品管理系统 - 编辑库存</title>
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
        .form-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            max-width: 600px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="date"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .form-group textarea {
            height: 80px;
            resize: vertical;
        }
        .form-actions {
            margin-top: 20px;
        }
        .submit-btn {
            padding: 8px 16px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        .submit-btn:hover {
            background-color: #218838;
        }
        .cancel-btn {
            padding: 8px 16px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        .cancel-btn:hover {
            background-color: #545b62;
        }
        .error-message {
            color: #dc3545;
            margin-bottom: 15px;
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
        <h2>编辑库存</h2>
        <div class="form-container">
            <c:if test="${not empty error}">
                <div class="error-message">${error}</div>
            </c:if>
            <form action="/chemical-management/inventory/edit/${inventory.id}" method="post">
                <input type="hidden" name="id" value="${inventory.id}">
                <div class="form-group">
                    <label for="chemical.id">化学品：</label>
                    <select id="chemical.id" name="chemical.id" required>
                        <option value="">请选择化学品</option>
                        <c:forEach items="${chemicals}" var="chemical">
                            <option value="${chemical.id}" ${inventory.chemical.id == chemical.id ? 'selected' : ''}>${chemical.chineseName} (${chemical.casNumber})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="supplier.id">供应商：</label>
                    <select id="supplier.id" name="supplier.id" required>
                        <option value="">请选择供应商</option>
                        <c:forEach items="${suppliers}" var="supplier">
                            <option value="${supplier.id}" ${inventory.supplier.id == supplier.id ? 'selected' : ''}>${supplier.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="purchaseApplication.id">采购申请：</label>
                    <select id="purchaseApplication.id" name="purchaseApplication.id">
                        <option value="">请选择采购申请（可选）</option>
                        <c:forEach items="${purchaseApplications}" var="purchase">
                            <option value="${purchase.id}" ${inventory.purchaseApplication != null && inventory.purchaseApplication.id == purchase.id ? 'selected' : ''}>${purchase.id} - ${purchase.chemical.chineseName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="batchNumber">批次号：</label>
                    <input type="text" id="batchNumber" name="batchNumber" value="${inventory.batchNumber}" required>
                </div>
                <div class="form-group">
                    <label for="quantity">数量：</label>
                    <input type="number" id="quantity" name="quantity" value="${inventory.quantity}" required>
                </div>
                <div class="form-group">
                    <label for="unit">单位：</label>
                    <input type="text" id="unit" name="unit" value="${inventory.unit}" required>
                </div>
                <div class="form-group">
                    <label for="expiryDate">有效期：</label>
                    <input type="date" id="expiryDate" name="expiryDate" value="<fmt:formatDate value='${inventory.expiryDate}' pattern='yyyy-MM-dd' />" required>
                </div>
                <div class="form-group">
                    <label for="storageLocation">存储位置：</label>
                    <input type="text" id="storageLocation" name="storageLocation" value="${inventory.storageLocation}" required>
                </div>
                <div class="form-group">
                    <label for="status">状态：</label>
                    <select id="status" name="status" required>
                        <option value="在库" ${inventory.status == '在库' ? 'selected' : ''}>在库</option>
                        <option value="出库" ${inventory.status == '出库' ? 'selected' : ''}>出库</option>
                        <option value="过期" ${inventory.status == '过期' ? 'selected' : ''}>过期</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="remarks">备注：</label>
                    <textarea id="remarks" name="remarks">${inventory.remarks}</textarea>
                </div>
                <div class="form-actions">
                    <button type="submit" class="submit-btn">保存修改</button>
                    <a href="/chemical-management/inventory/list" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
