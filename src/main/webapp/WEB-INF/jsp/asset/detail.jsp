<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>资产详情 - 企业固定资产管理系统</title>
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
        .detail-item {
            margin-bottom: 15px;
        }
        .detail-item label {
            display: inline-block;
            width: 120px;
            font-weight: bold;
        }
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            text-decoration: none;
            color: #007bff;
        }
        .edit-link {
            display: inline-block;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 20px;
        }
        .edit-link:hover {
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
        <a href="/asset/list" class="back-link">返回资产列表</a>
        <h2>资产详情</h2>
        <div class="detail-item">
            <label>资产名称：</label>
            <span>${asset.name}</span>
        </div>
        <div class="detail-item">
            <label>资产分类：</label>
            <span>${asset.category.name}</span>
        </div>
        <div class="detail-item">
            <label>规格型号：</label>
            <span>${asset.specification}</span>
        </div>
        <div class="detail-item">
            <label>购买日期：</label>
            <span><fmt:formatDate value="${asset.purchaseDate}" pattern="yyyy-MM-dd"/></span>
        </div>
        <div class="detail-item">
            <label>价格：</label>
            <span>${asset.price}</span>
        </div>
        <div class="detail-item">
            <label>供应商：</label>
            <span>${asset.supplier != null ? asset.supplier.name : ''}</span>
        </div>
        <div class="detail-item">
            <label>使用部门：</label>
            <span>${asset.department != null ? asset.department.name : ''}</span>
        </div>
        <div class="detail-item">
            <label>使用人：</label>
            <span>${asset.user != null ? asset.user.realName : ''}</span>
        </div>
        <div class="detail-item">
            <label>状态：</label>
            <span>
                <c:choose>
                    <c:when test="${asset.status == 'available'}">可用</c:when>
                    <c:when test="${asset.status == 'used'}">已领用</c:when>
                    <c:when test="${asset.status == 'maintenance'}">维修中</c:when>
                    <c:when test="${asset.status == 'discarded'}">已报废</c:when>
                </c:choose>
            </span>
        </div>
        <div class="detail-item">
            <label>描述：</label>
            <span>${asset.description}</span>
        </div>
        <a href="/asset/edit/${asset.id}" class="edit-link">编辑资产</a>
    </div>
</body>
</html>
