<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>古籍档案管理</title>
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
        .header .actions {
            display: flex;
            align-items: center;
        }
        .header .actions a {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            background-color: #007bff;
            border-radius: 3px;
            margin-left: 10px;
        }
        .header .actions a:hover {
            background-color: #0056b3;
        }
        .content {
            padding: 20px;
        }
        .table-container {
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }
        .table-container h2 {
            margin-top: 0;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table th, table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        table th {
            background-color: #f8f9fa;
            font-weight: bold;
        }
        table tr:hover {
            background-color: #f5f5f5;
        }
        .btn-edit {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            background-color: #ffc107;
            border-radius: 3px;
            margin-right: 5px;
        }
        .btn-edit:hover {
            background-color: #e0a800;
        }
        .btn-delete {
            color: white;
            text-decoration: none;
            padding: 5px 10px;
            background-color: #dc3545;
            border-radius: 3px;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>古籍档案管理</h1>
        <div class="actions">
            <a href="${pageContext.request.contextPath}/index">首页</a>
            <a href="${pageContext.request.contextPath}/ancient-book/add">添加古籍</a>
        </div>
    </div>
    <div class="content">
        <div class="table-container">
            <h2>古籍档案列表</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>题名</th>
                        <th>作者</th>
                        <th>版本</th>
                        <th>年代</th>
                        <th>文物级别</th>
                        <th>数字化状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${ancientBooks}" var="book">
                        <tr>
                            <td>${book.id}</td>
                            <td>${book.title}</td>
                            <td>${book.author}</td>
                            <td>${book.version}</td>
                            <td>${book.year}</td>
                            <td>${book.culturalLevel}</td>
                            <td>${book.digitalStatus}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/ancient-book/edit/${book.id}" class="btn-edit">编辑</a>
                                <a href="${pageContext.request.contextPath}/ancient-book/delete/${book.id}" class="btn-delete" onclick="return confirm('确定要删除这本古籍吗？')">删除</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
