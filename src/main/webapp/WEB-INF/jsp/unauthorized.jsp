<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>未授权 - 企业固定资产管理系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f0f0f0;
        }
        .unauthorized-container {
            text-align: center;
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .unauthorized-container h2 {
            color: #dc3545;
            margin-bottom: 20px;
        }
        .unauthorized-container a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 20px;
        }
        .unauthorized-container a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="unauthorized-container">
        <h2>未授权访问</h2>
        <p>您没有权限访问此页面，请联系管理员获取权限。</p>
        <a href="/index">返回首页</a>
    </div>
</body>
</html>
