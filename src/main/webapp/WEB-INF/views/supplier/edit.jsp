<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>危化品管理系统 - 编辑供应商</title>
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
        .form-group input[type="email"],
        .form-group textarea,
        .form-group select {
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
        <h2>编辑供应商</h2>
        <div class="form-container">
            <c:if test="${not empty error}">
                <div class="error-message">${error}</div>
            </c:if>
            <form action="/chemical-management/supplier/edit/${supplier.id}" method="post">
                <input type="hidden" name="id" value="${supplier.id}">
                <div class="form-group">
                    <label for="name">供应商名称：</label>
                    <input type="text" id="name" name="name" value="${supplier.name}" required>
                </div>
                <div class="form-group">
                    <label for="contactPerson">联系人：</label>
                    <input type="text" id="contactPerson" name="contactPerson" value="${supplier.contactPerson}" required>
                </div>
                <div class="form-group">
                    <label for="contactPhone">联系电话：</label>
                    <input type="text" id="contactPhone" name="contactPhone" value="${supplier.contactPhone}" required>
                </div>
                <div class="form-group">
                    <label for="email">电子邮箱：</label>
                    <input type="email" id="email" name="email" value="${supplier.email}">
                </div>
                <div class="form-group">
                    <label for="address">地址：</label>
                    <textarea id="address" name="address" required>${supplier.address}</textarea>
                </div>
                <div class="form-group">
                    <label for="description">描述：</label>
                    <textarea id="description" name="description">${supplier.description}</textarea>
                </div>
                <div class="form-group">
                    <label for="status">状态：</label>
                    <select id="status" name="status">
                        <option value="true" ${supplier.status ? 'selected' : ''}>启用</option>
                        <option value="false" ${not supplier.status ? 'selected' : ''}>禁用</option>
                    </select>
                </div>
                <div class="form-actions">
                    <button type="submit" class="submit-btn">保存</button>
                    <a href="/chemical-management/supplier/list" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
