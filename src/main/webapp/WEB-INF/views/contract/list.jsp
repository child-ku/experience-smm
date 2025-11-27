<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同管理系统 - 合同列表</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #333;
            color: #fff;
            padding: 10px;
            text-align: center;
        }
        .nav {
            background-color: #f0f0f0;
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .nav a {
            margin-right: 20px;
            text-decoration: none;
            color: #333;
        }
        .nav a:hover {
            color: #4CAF50;
        }
        .content {
            padding: 20px;
        }
        .content h2 {
            margin-bottom: 20px;
        }
        .add-btn {
            display: inline-block;
            padding: 8px 16px;
            background-color: #4CAF50;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
            margin-bottom: 20px;
        }
        .add-btn:hover {
            background-color: #45a049;
        }
        .contract-table {
            width: 100%;
            border-collapse: collapse;
        }
        .contract-table th, .contract-table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        .contract-table th {
            background-color: #f2f2f2;
        }
        .contract-table tr:hover {
            background-color: #f5f5f5;
        }
        .action-links a {
            margin-right: 10px;
            text-decoration: none;
            color: #333;
        }
        .action-links a:hover {
            color: #4CAF50;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>合同管理系统</h1>
    </div>
    <div class="nav">
        <a href="${pageContext.request.contextPath}/index">首页</a>
        <a href="${pageContext.request.contextPath}/contract/list">合同管理</a>
        <a href="${pageContext.request.contextPath}/logout">退出登录</a>
    </div>
    <div class="content">
        <h2>合同列表</h2>
        <a href="${pageContext.request.contextPath}/contract/add" class="add-btn">新建合同</a>
        <table class="contract-table">
            <thead>
                <tr>
                    <th>合同编号</th>
                    <th>合同名称</th>
                    <th>合同类型</th>
                    <th>签约对象</th>
                    <th>合同金额</th>
                    <th>签约日期</th>
                    <th>状态</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${contracts}" var="contract">
                    <tr>
                        <td>${contract.contractNo}</td>
                        <td>${contract.contractName}</td>
                        <td>${contract.contractType}</td>
                        <td>${contract.signingObject}</td>
                        <td>${contract.contractAmount}</td>
                        <td>
                            <fmt:formatDate value="${contract.signingDate}" pattern="yyyy-MM-dd"/>
                        </td>
                        <td>${contract.status}</td>
                        <td class="action-links">
                            <a href="${pageContext.request.contextPath}/contract/view?id=${contract.id}">查看</a>
                            <a href="${pageContext.request.contextPath}/contract/edit?id=${contract.id}">编辑</a>
                            <a href="${pageContext.request.contextPath}/contract/delete?id=${contract.id}" onclick="return confirm('确定要删除吗？')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>