<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>资产列表 - 企业固定资产管理系统</title>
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
        .search-form input, .search-form select, .search-form button {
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
        .add-btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        .add-btn:hover {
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
        <h2>资产列表</h2>
        <a href="/asset/add" class="add-btn">添加资产</a>
        
        <div class="search-form">
            <form action="/asset/list" method="get">
                <select name="categoryId">
                    <option value="">所有分类</option>
                    <c:forEach items="${categories}" var="category">
                        <option value="${category.id}" ${category.id == categoryId ? 'selected' : ''}>${category.name}</option>
                    </c:forEach>
                </select>
                <select name="departmentId">
                    <option value="">所有部门</option>
                    <c:forEach items="${departments}" var="department">
                        <option value="${department.id}" ${department.id == departmentId ? 'selected' : ''}>${department.name}</option>
                    </c:forEach>
                </select>
                <select name="status">
                    <option value="">所有状态</option>
                    <option value="available" ${status == 'available' ? 'selected' : ''}>可用</option>
                    <option value="used" ${status == 'used' ? 'selected' : ''}>已领用</option>
                    <option value="maintenance" ${status == 'maintenance' ? 'selected' : ''}>维修中</option>
                    <option value="discarded" ${status == 'discarded' ? 'selected' : ''}>已报废</option>
                </select>
                <button type="submit">查询</button>
            </form>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>资产名称</th>
                        <th>分类</th>
                        <th>规格型号</th>
                        <th>购买日期</th>
                        <th>价格</th>
                        <th>供应商</th>
                        <th>使用部门</th>
                        <th>使用人</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${assets}" var="asset">
                        <tr>
                            <td>${asset.name}</td>
                            <td>${asset.category.name}</td>
                            <td>${asset.specification}</td>
                            <td><fmt:formatDate value="${asset.purchaseDate}" pattern="yyyy-MM-dd"/></td>
                            <td>${asset.price}</td>
                            <td>${asset.supplier != null ? asset.supplier.name : ''}</td>
                            <td>${asset.department != null ? asset.department.name : ''}</td>
                            <td>${asset.user != null ? asset.user.realName : ''}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${asset.status == 'available'}">可用</c:when>
                                    <c:when test="${asset.status == 'used'}">已领用</c:when>
                                    <c:when test="${asset.status == 'maintenance'}">维修中</c:when>
                                    <c:when test="${asset.status == 'discarded'}">已报废</c:when>
                                </c:choose>
                            </td>
                            <td class="action-links">
                                <a href="/asset/detail/${asset.id}">详情</a>
                                <a href="/asset/edit/${asset.id}">编辑</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
