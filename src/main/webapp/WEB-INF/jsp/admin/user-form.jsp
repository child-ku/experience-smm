<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>${user.id == null ? '添加用户' : '编辑用户'}</title>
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
        .header .actions a {
            padding: 8px 16px;
            background-color: #6c757d;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }
        .header .actions a:hover {
            background-color: #5a6268;
        }
        .content {
            padding: 20px;
            max-width: 600px;
            margin: 0 auto;
        }
        .user-form {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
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
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
        }
        .form-group button {
            padding: 10px 20px;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            margin-right: 10px;
        }
        .form-group button:hover {
            background-color: #0056b3;
        }
        .form-group .cancel-btn {
            background-color: #6c757d;
        }
        .form-group .cancel-btn:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>${user.id == null ? '添加用户' : '编辑用户'}</h1>
        <div class="actions">
            <a href="/admin/users">返回用户列表</a>
        </div>
    </div>

    <div class="content">
        <div class="user-form">
            <form action="/admin/users/save" method="post">
                <input type="hidden" name="id" value="${user.id}">
                <div class="form-group">
                    <label for="username">用户名:</label>
                    <input type="text" id="username" name="username" value="${user.username}" required>
                </div>
                <div class="form-group">
                    <label for="password">密码:</label>
                    <input type="password" id="password" name="password" value="${user.password}" required>
                </div>
                <div class="form-group">
                    <label for="name">姓名:</label>
                    <input type="text" id="name" name="name" value="${user.name}" required>
                </div>
                <div class="form-group">
                    <label for="email">邮箱:</label>
                    <input type="email" id="email" name="email" value="${user.email}">
                </div>
                <div class="form-group">
                    <label for="phone">电话:</label>
                    <input type="text" id="phone" name="phone" value="${user.phone}">
                </div>
                <div class="form-group">
                    <label for="role">角色:</label>
                    <select id="role" name="role" required>
                        <option value="admin" ${user.role == 'admin' ? 'selected' : ''}>管理员</option>
                        <option value="hr" ${user.role == 'hr' ? 'selected' : ''}>HR</option>
                        <option value="employee" ${user.role == 'employee' || user.role == null ? 'selected' : ''}>员工</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="status">状态:</label>
                    <select id="status" name="status" required>
                        <option value="1" ${user.status == 1 || user.status == null ? 'selected' : ''}>激活</option>
                        <option value="0" ${user.status == 0 ? 'selected' : ''}>禁用</option>
                    </select>
                </div>
                <div class="form-group">
                    <button type="submit">保存</button>
                    <a href="/admin/users" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>