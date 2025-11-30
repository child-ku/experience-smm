<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>需求审批列表</title>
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
            font-weight: bold;
            color: #495057;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .action-link {
            color: #007bff;
            text-decoration: none;
            padding: 5px 10px;
            border: 1px solid #007bff;
            border-radius: 4px;
            font-size: 14px;
        }
        .action-link:hover {
            background-color: #007bff;
            color: white;
        }
        .no-data {
            text-align: center;
            padding: 50px;
            color: #666;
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
        <h2>需求审批列表</h2>
        <c:if test="${not empty message}">
            <div class="success-message">${message}</div>
        </c:if>
        <div class="table-container">
            <c:if test="${demands.size() == 0}">
                <div class="no-data">没有待审批的培训需求</div>
            </c:if>
            <c:if test="${demands.size() > 0}">
                <table>
                    <thead>
                        <tr>
                            <th>需求类型</th>
                            <th>标题</th>
                            <th>提交部门</th>
                            <th>提交人</th>
                            <th>提交时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${demands}" var="demand">
                            <tr>
                                <td>
                                    <c:if test="${demand.demandType == 'SURVEY'}">部门需求调研</c:if>
                                    <c:if test="${demand.demandType == 'INDIVIDUAL'}">个人需求申报</c:if>
                                </td>
                                <td>${demand.title}</td>
                                <td>${demand.department}</td>
                                <td>${demand.proposerName}</td>
                                <td><fmt:formatDate value="${demand.proposeTime}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                                <td>
                                    <a href="/training-demand-system/demand/approve/${demand.id}" class="action-link">审批</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </div>
    </div>
</body>
</html>
