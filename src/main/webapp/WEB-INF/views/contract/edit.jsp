<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同管理系统 - 编辑合同</title>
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
        .form-container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 5px;
            border: 1px solid #ddd;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group input[type="text"],
        .form-group input[type="date"],
        .form-group input[type="number"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .form-buttons {
            text-align: center;
            margin-top: 20px;
        }
        .form-buttons button {
            padding: 10px 20px;
            margin: 0 10px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        .submit-btn {
            background-color: #4CAF50;
            color: #fff;
        }
        .submit-btn:hover {
            background-color: #45a049;
        }
        .cancel-btn {
            background-color: #f44336;
            color: #fff;
        }
        .cancel-btn:hover {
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
        <h2>编辑合同</h2>
        <div class="form-container">
            <form action="${pageContext.request.contextPath}/contract/edit" method="post">
                <input type="hidden" name="id" value="${contract.id}">
                <div class="form-group">
                    <label for="contractNo">合同编号：</label>
                    <input type="text" id="contractNo" name="contractNo" value="${contract.contractNo}" required>
                </div>
                <div class="form-group">
                    <label for="contractName">合同名称：</label>
                    <input type="text" id="contractName" name="contractName" value="${contract.contractName}" required>
                </div>
                <div class="form-group">
                    <label for="contractType">合同类型：</label>
                    <select id="contractType" name="contractType" required>
                        <option value="销售合同" ${contract.contractType == '销售合同' ? 'selected' : ''}>销售合同</option>
                        <option value="采购合同" ${contract.contractType == '采购合同' ? 'selected' : ''}>采购合同</option>
                        <option value="服务合同" ${contract.contractType == '服务合同' ? 'selected' : ''}>服务合同</option>
                        <option value="租赁合同" ${contract.contractType == '租赁合同' ? 'selected' : ''}>租赁合同</option>
                        <option value="其他" ${contract.contractType == '其他' ? 'selected' : ''}>其他</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="signingObject">签约对象：</label>
                    <input type="text" id="signingObject" name="signingObject" value="${contract.signingObject}" required>
                </div>
                <div class="form-group">
                    <label for="contractAmount">合同金额：</label>
                    <input type="number" id="contractAmount" name="contractAmount" step="0.01" value="${contract.contractAmount}" required>
                </div>
                <div class="form-group">
                    <label for="signingDate">签约日期：</label>
                    <input type="date" id="signingDate" name="signingDate" value="${contract.signingDate}" required>
                </div>
                <div class="form-group">
                    <label for="effectiveDate">生效日期：</label>
                    <input type="date" id="effectiveDate" name="effectiveDate" value="${contract.effectiveDate}" required>
                </div>
                <div class="form-group">
                    <label for="expireDate">到期日期：</label>
                    <input type="date" id="expireDate" name="expireDate" value="${contract.expireDate}" required>
                </div>
                <div class="form-group">
                    <label for="mainClauses">主要条款：</label>
                    <textarea id="mainClauses" name="mainClauses">${contract.mainClauses}</textarea>
                </div>
                <div class="form-group">
                    <label for="deliveryContent">交付内容：</label>
                    <textarea id="deliveryContent" name="deliveryContent">${contract.deliveryContent}</textarea>
                </div>
                <div class="form-group">
                    <label for="serviceStandard">服务标准：</label>
                    <textarea id="serviceStandard" name="serviceStandard">${contract.serviceStandard}</textarea>
                </div>
                <div class="form-group">
                    <label for="liability">违约责任：</label>
                    <textarea id="liability" name="liability">${contract.liability}</textarea>
                </div>
                <div class="form-buttons">
                    <button type="submit" class="submit-btn">保存</button>
                    <button type="button" class="cancel-btn" onclick="history.back()">取消</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>