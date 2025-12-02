<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>编辑客户</title>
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
            max-width: 600px;
            margin: 0 auto;
        }
        .page-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        .page-header h2 {
            color: #333;
            font-weight: normal;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #666;
            font-weight: bold;
        }
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }
        .form-actions {
            margin-top: 20px;
            display: flex;
            gap: 10px;
        }
        .btn-submit {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        .btn-submit:hover {
            background-color: #0056b3;
        }
        .btn-back {
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 4px;
            font-size: 14px;
        }
        .btn-back:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h2>编辑客户</h2>
        </div>
        <form:form modelAttribute="customer" action="/customer/edit" method="post">
            <form:hidden path="id"/>
            <div class="form-group">
                <label for="name">姓名</label>
                <form:input path="name" id="name" required="required" placeholder="请输入客户姓名"/>
            </div>
            <div class="form-group">
                <label for="phone">电话</label>
                <form:input path="phone" id="phone" required="required" placeholder="请输入客户电话"/>
            </div>
            <div class="form-group">
                <label for="address">地址</label>
                <form:input path="address" id="address" required="required" placeholder="请输入客户地址"/>
            </div>
            <div class="form-group">
                <label for="floor">楼层</label>
                <form:input path="floor" id="floor" placeholder="请输入客户楼层"/>
            </div>
            <div class="form-group">
                <label for="preferredBrand">偏好品牌</label>
                <form:input path="preferredBrand" id="preferredBrand" placeholder="请输入偏好品牌"/>
            </div>
            <div class="form-group">
                <label for="creditLimit">信用额度</label>
                <form:input path="creditLimit" id="creditLimit" type="number" step="0.01" placeholder="请输入信用额度"/>
            </div>
            <div class="form-group">
                <label for="specialNotes">特殊要求</label>
                <form:textarea path="specialNotes" id="specialNotes" placeholder="请输入特殊要求备注"/>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn-submit">保存</button>
                <a href="/customer/list" class="btn-back">返回</a>
            </div>
        </form:form>
    </div>
</body>
</html>
