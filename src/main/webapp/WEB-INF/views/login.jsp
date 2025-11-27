<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同管理系统 - 登录</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }
        .login-container {
            width: 350px;
            margin: 100px auto;
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .login-title {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
            font-size: 24px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555;
        }
        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
        }
        .login-btn {
            width: 100%;
            padding: 10px;
            background-color: #428bca;
            color: white;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-size: 16px;
        }
        .login-btn:hover {
            background-color: #3071a9;
        }
        .error-message {
            color: #d9534f;
            text-align: center;
            margin-bottom: 15px;
        }
        .checkbox-group {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2 class="login-title">合同管理系统</h2>
        <c:if test="${not empty error}">
            <div class="error-message">${error}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" required>
            </div>
            <div class="form-group">
                <label for="password">密码：</label>
                <input type="password" id="password" name="password" required>
            </div>
            <div class="checkbox-group">
                <label><input type="checkbox" name="rememberMe"> 记住我</label>
            </div>
            <button type="submit" class="login-btn">登录</button>
        </form>
        <div style="margin-top: 15px; text-align: center; font-size: 12px; color: #999;">
            <p>系统管理员：admin / admin</p>
            <p>部门经理：manager / 123456</p>
            <p>业务人员：sales / 123456</p>
            <p>法务人员：legal / 123456</p>
            <p>财务人员：finance / 123456</p>
            <p>只读用户：viewer / 123456</p>
        </div>
    </div>
</body>
</html>