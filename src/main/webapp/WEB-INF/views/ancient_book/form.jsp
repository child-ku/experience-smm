<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>古籍档案表单</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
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
        .header .actions a {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            background-color: #007bff;
            border-radius: 3px;
        }
        .header .actions a:hover {
            background-color: #0056b3;
        }
        .content {
            padding: 20px;
        }
        .form-container {
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            max-width: 600px;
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
            font-weight: bold;
        }
        .form-group input, .form-group select, .form-group textarea {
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
        .form-group .btn-cancel {
            background-color: #6c757d;
        }
        .form-group .btn-cancel:hover {
            background-color: #545b62;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>古籍档案管理</h1>
        <div class="actions">
            <a href="${pageContext.request.contextPath}/ancient-book/list">返回列表</a>
        </div>
    </div>
    <div class="content">
        <div class="form-container">
            <h2>${ancientBook.id == null ? '添加古籍' : '编辑古籍'}</h2>
            <form action="${pageContext.request.contextPath}/ancient-book/save" method="post">
                <input type="hidden" name="id" value="${ancientBook.id}">
                <div class="form-group">
                    <label for="title">题名：</label>
                    <input type="text" id="title" name="title" value="${ancientBook.title}" required>
                </div>
                <div class="form-group">
                    <label for="author">作者：</label>
                    <input type="text" id="author" name="author" value="${ancientBook.author}">
                </div>
                <div class="form-group">
                    <label for="version">版本：</label>
                    <input type="text" id="version" name="version" value="${ancientBook.version}">
                </div>
                <div class="form-group">
                    <label for="year">年代：</label>
                    <input type="text" id="year" name="year" value="${ancientBook.year}">
                </div>
                <div class="form-group">
                    <label for="format">版式：</label>
                    <input type="text" id="format" name="format" value="${ancientBook.format}">
                </div>
                <div class="form-group">
                    <label for="size">尺寸：</label>
                    <input type="text" id="size" name="size" value="${ancientBook.size}">
                </div>
                <div class="form-group">
                    <label for="preservationStatus">保存状态：</label>
                    <input type="text" id="preservationStatus" name="preservationStatus" value="${ancientBook.preservationStatus}">
                </div>
                <div class="form-group">
                    <label for="restorationHistory">修复历史：</label>
                    <textarea id="restorationHistory" name="restorationHistory">${ancientBook.restorationHistory}</textarea>
                </div>
                <div class="form-group">
                    <label for="culturalLevel">文物级别：</label>
                    <select id="culturalLevel" name="culturalLevel">
                        <option value="普通古籍" ${ancientBook.culturalLevel == '普通古籍' ? 'selected' : ''}>普通古籍</option>
                        <option value="二级文物" ${ancientBook.culturalLevel == '二级文物' ? 'selected' : ''}>二级文物</option>
                        <option value="一级文物" ${ancientBook.culturalLevel == '一级文物' ? 'selected' : ''}>一级文物</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="digitalStatus">数字化状态：</label>
                    <select id="digitalStatus" name="digitalStatus">
                        <option value="待数字化" ${ancientBook.digitalStatus == '待数字化' ? 'selected' : ''}>待数字化</option>
                        <option value="采集中" ${ancientBook.digitalStatus == '采集中' ? 'selected' : ''}>采集中</option>
                        <option value="处理中" ${ancientBook.digitalStatus == '处理中' ? 'selected' : ''}>处理中</option>
                        <option value="已发布" ${ancientBook.digitalStatus == '已发布' ? 'selected' : ''}>已发布</option>
                        <option value="已归档" ${ancientBook.digitalStatus == '已归档' ? 'selected' : ''}>已归档</option>
                    </select>
                </div>
                <div class="form-group">
                    <button type="submit">保存</button>
                    <a href="${pageContext.request.contextPath}/ancient-book/list" class="btn-cancel">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
