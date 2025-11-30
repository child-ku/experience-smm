<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>提交培训需求</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #007bff;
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
            font-size: 14px;
        }
        .header .user-info a {
            color: white;
            text-decoration: none;
            margin-left: 15px;
        }
        .nav {
            background-color: #343a40;
            color: white;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 5px 10px;
            border-radius: 4px;
        }
        .nav a:hover {
            background-color: #495057;
        }
        .content {
            padding: 20px;
            margin: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: bold;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .form-group textarea {
            height: 150px;
            resize: vertical;
        }
        .form-group button {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        .form-group button:hover {
            background-color: #0056b3;
        }
        .success-message {
            color: green;
            margin-bottom: 15px;
            padding: 10px;
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>培训需求管理系统</h1>
        <div class="user-info">
            欢迎您，${currentUser.name}（${currentUser.role}）
            <a href="/training-demand-system/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <a href="/training-demand-system/index">首页</a>
        <a href="/training-demand-system/demand/submit">提交需求</a>
        <a href="/training-demand-system/demand/my">我的需求</a>
        <a href="/training-demand-system/demand/approve/list">需求审批</a>
        <a href="/training-demand-system/demand/analysis">需求分析</a>
    </div>
    <div class="content">
        <h2>提交培训需求</h2>
        <c:if test="${not empty message}">
            <div class="success-message">${message}</div>
        </c:if>
        <form action="/training-demand-system/demand/submit" method="post">
            <div class="form-group">
                <label for="demandType">需求类型：</label>
                <select id="demandType" name="demandType" required>
                    <option value="SURVEY">部门需求调研</option>
                    <option value="INDIVIDUAL">个人需求申报</option>
                </select>
            </div>
            <div class="form-group">
                <label for="title">需求标题：</label>
                <input type="text" id="title" name="title" required>
            </div>
            <div class="form-group">
                <label for="content">需求内容：</label>
                <textarea id="content" name="content" required></textarea>
            </div>
            <div class="form-group">
                <button type="submit">提交需求</button>
                <button type="reset">重置</button>
            </div>
        </form>
    </div>
</body>
</html>
