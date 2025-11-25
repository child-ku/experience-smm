<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>员工表单</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f0f0f0;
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
            background-color: #0056b3;
            padding: 5px 10px;
            border-radius: 3px;
            margin-left: 10px;
        }
        .header a:hover {
            background-color: #004085;
        }
        .content {
            padding: 20px;
        }
        .form-container {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            margin: 0 auto;
        }
        .form-container h2 {
            margin-top: 0;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        .form-group button {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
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
            background-color: #545b62;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>员工考勤系统</h1>
        <div>
            <a href="${pageContext.request.contextPath}/admin/users">员工列表</a>
            <a href="${pageContext.request.contextPath}/index">首页</a>
            <a href="${pageContext.request.contextPath}/logout">退出登录</a>
        </div>
    </div>
    <div class="content">
        <div class="form-container">
            <h2>${user.id == null ? '添加员工' : '编辑员工'}</h2>
            <form action="${user.id == null ? pageContext.request.contextPath + '/admin/users/add' : pageContext.request.contextPath + '/admin/users/edit/' + user.id}" method="post">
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
                    <label for="role">角色:</label>
                    <select id="role" name="role" required>
                        <option value="admin" ${user.role == 'admin' ? 'selected' : ''}>管理员</option>
                        <option value="hr" ${user.role == 'hr' ? 'selected' : ''}>HR</option>
                        <option value="employee" ${user.role == 'employee' ? 'selected' : ''}>员工</option>
                    </select>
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
                    <button type="submit">保存</button>
                    <a href="${pageContext.request.contextPath}/admin/users" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>