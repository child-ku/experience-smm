<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>危化品管理系统 - 添加危化品</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #333;
            color: white;
            padding: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 20px;
        }
        .header a {
            color: white;
            text-decoration: none;
        }
        .nav {
            background-color: #f0f0f0;
            padding: 10px;
        }
        .nav ul {
            list-style-type: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        .nav li {
            margin-right: 20px;
        }
        .nav a {
            text-decoration: none;
            color: #333;
        }
        .nav a:hover {
            color: #4CAF50;
        }
        .content {
            padding: 20px;
        }
        .page-title {
            margin-bottom: 20px;
            color: #333;
        }
        .form-container {
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 8px;
            width: 600px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }
        .form-group input, .form-group textarea, .form-group select {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .form-buttons {
            display: flex;
            justify-content: flex-end;
            margin-top: 20px;
        }
        .submit-btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 10px;
        }
        .submit-btn:hover {
            background-color: #45a049;
        }
        .cancel-btn {
            background-color: #f44336;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .cancel-btn:hover {
            background-color: #d32f2f;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>危化品管理系统</h1>
        <div>
            <span>欢迎, ${sessionScope.user}</span>
            <a href="/hazard/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <ul>
            <li><a href="/hazard/index">首页</a></li>
            <li><a href="/hazard/chemical/list">危化品管理</a></li>
            <li><a href="/hazard/purchase/list">采购管理</a></li>
            <li><a href="/hazard/inventory/list">库存管理</a></li>
            <li><a href="/hazard/supplier/list">供应商管理</a></li>
        </ul>
    </div>
    <div class="content">
        <h2 class="page-title">添加危化品</h2>
        <div class="form-container">
            <form action="/hazard/chemical/add" method="post">
                <div class="form-group">
                    <label for="casNumber">CAS号:</label>
                    <input type="text" id="casNumber" name="casNumber" required>
                </div>
                <div class="form-group">
                    <label for="chineseName">中文名称:</label>
                    <input type="text" id="chineseName" name="chineseName" required>
                </div>
                <div class="form-group">
                    <label for="englishName">英文名称:</label>
                    <input type="text" id="englishName" name="englishName">
                </div>
                <div class="form-group">
                    <label for="molecularFormula">分子式:</label>
                    <input type="text" id="molecularFormula" name="molecularFormula">
                </div>
                <div class="form-group">
                    <label for="hazardCategory">危险性分类:</label>
                    <select id="hazardCategory" name="hazardCategory">
                        <option value="易燃">易燃</option>
                        <option value="易爆">易爆</option>
                        <option value="腐蚀">腐蚀</option>
                        <option value="有毒">有毒</option>
                        <option value="其他">其他</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="storageTemperature">存储温度要求:</label>
                    <input type="text" id="storageTemperature" name="storageTemperature" placeholder="例如: 2-8°C">
                </div>
                <div class="form-group">
                    <label for="storageHumidity">存储湿度要求:</label>
                    <input type="text" id="storageHumidity" name="storageHumidity" placeholder="例如: 40-60%">
                </div>
                <div class="form-group">
                    <label for="ventilationRequirement">通风要求:</label>
                    <textarea id="ventilationRequirement" name="ventilationRequirement"></textarea>
                </div>
                <div class="form-group">
                    <label for="otherRequirements">其他存储要求:</label>
                    <textarea id="otherRequirements" name="otherRequirements"></textarea>
                </div>
                <div class="form-group">
                    <label for="emergencyProcedure">应急处理预案:</label>
                    <textarea id="emergencyProcedure" name="emergencyProcedure"></textarea>
                </div>
                <div class="form-group">
                    <label for="msdsFilePath">MSDS文件路径:</label>
                    <input type="text" id="msdsFilePath" name="msdsFilePath" placeholder="例如: /uploads/msds/chemical1.pdf">
                </div>
                <div class="form-group">
                    <label for="msdsVersion">MSDS版本:</label>
                    <input type="text" id="msdsVersion" name="msdsVersion" placeholder="例如: 1.0">
                </div>
                <div class="form-buttons">
                    <a href="/hazard/chemical/list" class="cancel-btn">取消</a>
                    <button type="submit" class="submit-btn">添加</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
