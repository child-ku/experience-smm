<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>审批培训需求</title>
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
        .content h2 {
            color: #333;
            margin-bottom: 20px;
        }
        .demand-info {
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 4px;
        }
        .demand-info .field {
            margin-bottom: 10px;
        }
        .demand-info .field label {
            font-weight: bold;
            color: #495057;
            display: inline-block;
            width: 100px;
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
        .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            height: 100px;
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
        .form-group .reject-btn {
            background-color: #dc3545;
        }
        .form-group .reject-btn:hover {
            background-color: #c82333;
        }
        .back-link {
            color: #007bff;
            text-decoration: none;
            padding: 5px 10px;
            border: 1px solid #007bff;
            border-radius: 4px;
            font-size: 14px;
            margin-bottom: 20px;
            display: inline-block;
        }
        .back-link:hover {
            background-color: #007bff;
            color: white;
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
        <h2>审批培训需求</h2>
        <a href="/training-demand-system/demand/approve/list" class="back-link">返回审批列表</a>
        <div class="demand-info">
            <div class="field">
                <label>需求类型：</label>
                <c:if test="${demand.demandType == 'SURVEY'}">部门需求调研</c:if>
                <c:if test="${demand.demandType == 'INDIVIDUAL'}">个人需求申报</c:if>
            </div>
            <div class="field">
                <label>标题：</label>${demand.title}
            </div>
            <div class="field">
                <label>提交部门：</label>${demand.department}
            </div>
            <div class="field">
                <label>提交人：</label>${demand.proposerName}
            </div>
            <div class="field">
                <label>提交时间：</label><fmt:formatDate value="${demand.proposeTime}" pattern="yyyy-MM-dd HH:mm:ss" />
            </div>
            <div class="field">
                <label>需求内容：</label><br>
                <p style="margin-top: 5px;">${demand.content}</p>
            </div>
        </div>
        <form action="/training-demand-system/demand/approve/${demand.id}" method="post">
            <div class="form-group">
                <label for="approvalComment">审批意见：</label>
                <textarea id="approvalComment" name="approvalComment" required></textarea>
            </div>
            <div class="form-group">
                <button type="submit" name="status" value="APPROVED">批准</button>
                <button type="submit" name="status" value="REJECTED" class="reject-btn">拒绝</button>
            </div>
        </form>
    </div>
</body>
</html>
