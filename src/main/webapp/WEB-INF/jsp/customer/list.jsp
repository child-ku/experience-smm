<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>客户管理</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .container {
            padding: 20px;
        }
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        .page-header h2 {
            color: #333;
            font-weight: normal;
        }
        .btn-add {
            background-color: #28a745;
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 4px;
        }
        .btn-add:hover {
            background-color: #218838;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
        }
        .table tr:hover {
            background-color: #f8f9fa;
        }
        .btn-action {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            border-radius: 3px;
            margin-right: 5px;
            font-size: 14px;
        }
        .btn-view {
            background-color: #17a2b8;
        }
        .btn-view:hover {
            background-color: #138496;
        }
        .btn-edit {
            background-color: #ffc107;
            color: #212529;
        }
        .btn-edit:hover {
            background-color: #e0a800;
        }
        .btn-delete {
            background-color: #dc3545;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h2>客户管理</h2>
            <a href="/customer/add" class="btn-add">添加客户</a>
        </div>
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>姓名</th>
                    <th>电话</th>
                    <th>地址</th>
                    <th>楼层</th>
                    <th>偏好品牌</th>
                    <th>信用额度</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${customers}" var="customer">
                    <tr>
                        <td>${customer.id}</td>
                        <td>${customer.name}</td>
                        <td>${customer.phone}</td>
                        <td>${customer.address}</td>
                        <td>${customer.floor}</td>
                        <td>${customer.preferredBrand}</td>
                        <td>${customer.creditLimit}</td>
                        <td>
                            <a href="/customer/view/${customer.id}" class="btn-action btn-view">查看</a>
                            <a href="/customer/edit/${customer.id}" class="btn-action btn-edit">编辑</a>
                            <a href="/customer/delete/${customer.id}" class="btn-action btn-delete" onclick="return confirm('确定要删除该客户吗？')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
