<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>未授权访问</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .unauthorized-container {
            text-align: center;
            padding: 50px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .unauthorized-container h1 {
            color: #dc3545;
            margin-bottom: 20px;
        }
        .unauthorized-container p {
            color: #666;
            margin-bottom: 30px;
            font-size: 16px;
        }
        .back-link {
            color: #007bff;
            text-decoration: none;
            padding: 10px 20px;
            border: 1px solid #007bff;
            border-radius: 4px;
            font-size: 14px;
        }
        .back-link:hover {
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>
    <div class="unauthorized-container">
        <h1>403 - 未授权访问</h1>
        <p>您没有权限访问此页面，请联系系统管理员获取相应权限。</p>
        <a href="javascript:history.back()" class="back-link">返回上一页</a>
    </div>
</body>
</html>
