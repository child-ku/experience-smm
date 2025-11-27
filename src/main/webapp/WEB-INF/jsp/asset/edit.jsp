<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>编辑资产 - 企业固定资产管理系统</title>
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
            max-width: 600px;
            margin: 0 auto;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .form-group button {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .form-group button:hover {
            background-color: #218838;
        }
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            text-decoration: none;
            color: #007bff;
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
        <a href="/asset/list" class="back-link">返回资产列表</a>
        <h2>编辑资产</h2>
        <form action="/asset/edit" method="post">
            <input type="hidden" name="id" value="${asset.id}">
            <div class="form-group">
                <label for="name">资产名称：</label>
                <input type="text" id="name" name="name" value="${asset.name}" required>
            </div>
            <div class="form-group">
                <label for="categoryId">资产分类：</label>
                <select id="categoryId" name="categoryId" required>
                    <option value="">请选择分类</option>
                    <c:forEach items="${categories}" var="category">
                        <option value="${category.id}" ${category.id == asset.category.id ? 'selected' : ''}>${category.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label for="specification">规格型号：</label>
                <input type="text" id="specification" name="specification" value="${asset.specification}">
            </div>
            <div class="form-group">
                <label for="purchaseDate">购买日期：</label>
                <input type="date" id="purchaseDate" name="purchaseDate" value="<fmt:formatDate value="${asset.purchaseDate}" pattern="yyyy-MM-dd"/>" required>
            </div>
            <div class="form-group">
                <label for="price">价格：</label>
                <input type="number" id="price" name="price" step="0.01" value="${asset.price}" required>
            </div>
            <div class="form-group">
                <label for="supplierId">供应商：</label>
                <select id="supplierId" name="supplierId">
                    <option value="">请选择供应商</option>
                    <c:forEach items="${suppliers}" var="supplier">
                        <option value="${supplier.id}" ${supplier.id == asset.supplier.id ? 'selected' : ''}>${supplier.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label for="status">状态：</label>
                <select id="status" name="status" required>
                    <option value="available" ${asset.status == 'available' ? 'selected' : ''}>可用</option>
                    <option value="used" ${asset.status == 'used' ? 'selected' : ''}>已领用</option>
                    <option value="maintenance" ${asset.status == 'maintenance' ? 'selected' : ''}>维修中</option>
                    <option value="discarded" ${asset.status == 'discarded' ? 'selected' : ''}>已报废</option>
                </select>
            </div>
            <div class="form-group">
                <label for="description">描述：</label>
                <textarea id="description" name="description">${asset.description}</textarea>
            </div>
            <div class="form-group">
                <button type="submit">保存修改</button>
            </div>
        </form>
    </div>
</body>
</html>
