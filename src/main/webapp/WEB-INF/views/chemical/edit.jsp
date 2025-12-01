<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>危化品管理系统 - 编辑危化品</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #343a40;
            color: white;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .header .user-info {
            font-size: 16px;
        }
        .header .user-info a {
            color: #ffc107;
            text-decoration: none;
            margin-left: 10px;
        }
        .nav {
            background-color: #007bff;
            color: white;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 5px 10px;
            border-radius: 3px;
        }
        .nav a:hover {
            background-color: #0056b3;
        }
        .content {
            padding: 20px;
        }
        .content h2 {
            margin-top: 0;
            color: #333;
        }
        .form-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            max-width: 600px;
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
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .form-actions {
            margin-top: 20px;
        }
        .submit-btn {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .submit-btn:hover {
            background-color: #218838;
        }
        .cancel-btn {
            padding: 10px 20px;
            background-color: #6c757d;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 10px;
            text-decoration: none;
            display: inline-block;
        }
        .cancel-btn:hover {
            background-color: #545b62;
        }
        .error {
            color: red;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>危化品管理系统</h1>
        <div class="user-info">
            欢迎, ${sessionScope.user} (${sessionScope.role}) | <a href="/chemical-management/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <a href="/chemical-management/index">首页</a>
        <a href="/chemical-management/chemical/list">危化品管理</a>
        <a href="/chemical-management/supplier/list">供应商管理</a>
        <a href="/chemical-management/purchase/list">采购申请管理</a>
        <a href="/chemical-management/inventory/list">库存管理</a>
    </div>
    <div class="content">
        <h2>编辑危化品</h2>
        <div class="form-container">
            <c:if test="${not empty error}">
                <div class="error">${error}</div>
            </c:if>
            <form action="/chemical-management/chemical/edit/${chemical.id}" method="post">
                <div class="form-group">
                    <label for="casNumber">CAS号：</label>
                    <input type="text" id="casNumber" name="casNumber" value="${chemical.casNumber}" required>
                </div>
                <div class="form-group">
                    <label for="chineseName">中文名称：</label>
                    <input type="text" id="chineseName" name="chineseName" value="${chemical.chineseName}" required>
                </div>
                <div class="form-group">
                    <label for="englishName">英文名称：</label>
                    <input type="text" id="englishName" name="englishName" value="${chemical.englishName}">
                </div>
                <div class="form-group">
                    <label for="molecularFormula">分子式：</label>
                    <input type="text" id="molecularFormula" name="molecularFormula" value="${chemical.molecularFormula}">
                </div>
                <div class="form-group">
                    <label for="dangerClassification">危险性分类：</label>
                    <select id="dangerClassification" name="dangerClassification" required>
                        <option value="" ${chemical.dangerClassification == '' ? 'selected' : ''}>请选择</option>
                        <option value="易燃" ${chemical.dangerClassification == '易燃' ? 'selected' : ''}>易燃</option>
                        <option value="易爆" ${chemical.dangerClassification == '易爆' ? 'selected' : ''}>易爆</option>
                        <option value="腐蚀" ${chemical.dangerClassification == '腐蚀' ? 'selected' : ''}>腐蚀</option>
                        <option value="有毒" ${chemical.dangerClassification == '有毒' ? 'selected' : ''}>有毒</option>
                        <option value="氧化剂" ${chemical.dangerClassification == '氧化剂' ? 'selected' : ''}>氧化剂</option>
                        <option value="放射性" ${chemical.dangerClassification == '放射性' ? 'selected' : ''}>放射性</option>
                        <option value="其他" ${chemical.dangerClassification == '其他' ? 'selected' : ''}>其他</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="storageRequirements">存储要求：</label>
                    <textarea id="storageRequirements" name="storageRequirements">${chemical.storageRequirements}</textarea>
                </div>
                <div class="form-group">
                    <label for="emergencyPlan">应急处理预案：</label>
                    <textarea id="emergencyPlan" name="emergencyPlan">${chemical.emergencyPlan}</textarea>
                </div>
                <div class="form-group">
                    <label for="msdsVersion">MSDS版本：</label>
                    <input type="text" id="msdsVersion" name="msdsVersion" value="${chemical.msdsVersion}">
                </div>
                <div class="form-group">
                    <label for="msdsFilePath">MSDS文件路径：</label>
                    <input type="text" id="msdsFilePath" name="msdsFilePath" value="${chemical.msdsFilePath}">
                </div>
                <div class="form-actions">
                    <button type="submit" class="submit-btn">保存</button>
                    <a href="/chemical-management/chemical/list" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
