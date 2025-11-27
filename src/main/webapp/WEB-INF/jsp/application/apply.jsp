<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>申请领用资产 - 企业固定资产管理系统</title>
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
        .form-group select, .form-group textarea, .form-group button {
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
        <a href="/application/list" class="back-link">返回领用申请列表</a>
        <h2>申请领用资产</h2>
        <form action="/application/apply" method="post">
            <div class="form-group">
                <label for="assetId">选择资产：</label>
                <select id="assetId" name="assetId" required>
                    <option value="">请选择可用资产</option>
                    <c:forEach items="${availableAssets}" var="asset">
                        <option value="${asset.id}">${asset.name} (${asset.specification})</option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label for="reason">申请原因：</label>
                <textarea id="reason" name="reason" required></textarea>
            </div>
            <div class="form-group">
                <button type="submit">提交申请</button>
            </div>
        </form>
    </div>
</body>
</html>
