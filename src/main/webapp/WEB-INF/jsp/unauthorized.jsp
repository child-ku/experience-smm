<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>未授权访问</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .unauthorized-container {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        .unauthorized-container h2 {
            color: #dc3545;
            margin-bottom: 15px;
        }
        .unauthorized-container p {
            color: #666;
            margin-bottom: 20px;
        }
        .unauthorized-container a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #007bff;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }
        .unauthorized-container a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="unauthorized-container">
        <h2>未授权访问</h2>
        <p>您没有权限访问该页面，请联系管理员获取相应权限。</p>
        <a href="/index">返回首页</a>
    </div>
</body>
</html>