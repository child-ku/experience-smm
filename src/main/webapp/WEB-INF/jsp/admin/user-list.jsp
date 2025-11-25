<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户管理</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #343a40;
            color: #fff;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .header .actions {
            display: flex;
            gap: 10px;
        }
        .header .actions a {
            padding: 8px 16px;
            background-color: #28a745;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }
        .header .actions a:hover {
            background-color: #218838;
        }
        .header .actions a.logout {
            background-color: #dc3545;
        }
        .header .actions a.logout:hover {
            background-color: #c82333;
        }
        .content {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .user-table {
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        .user-table table {
            width: 100%;
            border-collapse: collapse;
        }
        .user-table th,
        .user-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .user-table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
        }
        .user-table tr:hover {
            background-color: #f5f5f5;
        }
        .action-links a {
            margin-right: 10px;
            padding: 5px 10px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 14px;
        }
        .action-links .edit {
            background-color: #ffc107;
            color: #212529;
        }
        .action-links .edit:hover {
            background-color: #e0a800;
        }
        .action-links .delete {
            background-color: #dc3545;
            color: #fff;
        }
        .action-links .delete:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>用户管理</h1>
        <div class="actions">
            <a href="/admin/users/add">添加用户</a>
            <a href="/index">返回首页</a>
            <a href="/logout" class="logout">退出登录</a>
        </div>
    </div>

    <div class="content">
        <div class="user-table">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>用户名</th>
                        <th>姓名</th>
                        <th>邮箱</th>
                        <th>电话</th>
                        <th>角色</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${users}" var="user">
                        <tr>
                            <td>${user.id}</td>
                            <td>${user.username}</td>
                            <td>${user.name}</td>
                            <td>${user.email}</td>
                            <td>${user.phone}</td>
                            <td>${user.role}</td>
                            <td>${user.status == 1 ? '激活' : '禁用'}</td>
                            <td class="action-links">
                                <a href="/admin/users/edit/${user.id}" class="edit">编辑</a>
                                <a href="/admin/users/delete/${user.id}" class="delete" onclick="return confirm('确定要删除该用户吗？')">删除</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>