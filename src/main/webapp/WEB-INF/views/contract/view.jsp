<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同管理系统 - 查看合同</title>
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
        .contract-info {
            max-width: 800px;
            margin: 0 auto;
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 5px;
            border: 1px solid #ddd;
        }
        .info-row {
            margin-bottom: 15px;
        }
        .info-label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
            vertical-align: top;
        }
        .info-value {
            display: inline-block;
            width: calc(100% - 160px);
        }
        .action-buttons {
            text-align: center;
            margin-top: 20px;
        }
        .action-buttons button {
            padding: 10px 20px;
            margin: 0 10px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        .edit-btn {
            background-color: #4CAF50;
            color: #fff;
        }
        .edit-btn:hover {
            background-color: #45a049;
        }
        .back-btn {
            background-color: #f44336;
            color: #fff;
        }
        .back-btn:hover {
            background-color: #da190b;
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
        <h2>合同详情</h2>
        <div class="contract-info">
            <div class="info-row">
                <span class="info-label">合同编号：</span>
                <span class="info-value">${contract.contractNo}</span>
            </div>
            <div class="info-row">
                <span class="info-label">合同名称：</span>
                <span class="info-value">${contract.contractName}</span>
            </div>
            <div class="info-row">
                <span class="info-label">合同类型：</span>
                <span class="info-value">${contract.contractType}</span>
            </div>
            <div class="info-row">
                <span class="info-label">签约对象：</span>
                <span class="info-value">${contract.signingObject}</span>
            </div>
            <div class="info-row">
                <span class="info-label">合同金额：</span>
                <span class="info-value">${contract.contractAmount}</span>
            </div>
            <div class="info-row">
                <span class="info-label">签约日期：</span>
                <span class="info-value">${contract.signingDate}</span>
            </div>
            <div class="info-row">
                <span class="info-label">生效日期：</span>
                <span class="info-value">${contract.effectiveDate}</span>
            </div>
            <div class="info-row">
                <span class="info-label">到期日期：</span>
                <span class="info-value">${contract.expireDate}</span>
            </div>
            <div class="info-row">
                <span class="info-label">主要条款：</span>
                <span class="info-value">${contract.mainClauses}</span>
            </div>
            <div class="info-row">
                <span class="info-label">交付内容：</span>
                <span class="info-value">${contract.deliveryContent}</span>
            </div>
            <div class="info-row">
                <span class="info-label">服务标准：</span>
                <span class="info-value">${contract.serviceStandard}</span>
            </div>
            <div class="info-row">
                <span class="info-label">违约责任：</span>
                <span class="info-value">${contract.liability}</span>
            </div>
            <div class="info-row">
                <span class="info-label">合同状态：</span>
                <span class="info-value">${contract.status}</span>
            </div>
        </div>
        <div class="action-buttons">
            <button type="button" class="edit-btn" onclick="location.href='${pageContext.request.contextPath}/contract/edit?id=${contract.id}'">编辑</button>
            <button type="button" class="back-btn" onclick="history.back()">返回</button>
        </div>
    </div>
</body>
</html>