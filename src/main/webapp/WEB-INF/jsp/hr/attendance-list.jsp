<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>考勤管理</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #343a40;
            color: #fff;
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
            gap: 10px;
        }
        .header .actions a {
            padding: 8px 16px;
            background-color: #28a745;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }
        .header .actions a:hover {
            background-color: #218838;
        }
        .header .actions a.logout {
            background-color: #dc3545;
        }
        .header .actions a.logout:hover {
            background-color: #c82333;
        }
        .content {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .attendance-table {
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        .attendance-table table {
            width: 100%;
            border-collapse: collapse;
        }
        .attendance-table th,
        .attendance-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .attendance-table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
        }
        .attendance-table tr:hover {
            background-color: #f5f5f5;
        }
        .action-links a {
            margin-right: 10px;
            padding: 5px 10px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 14px;
        }
        .action-links .edit {
            background-color: #ffc107;
            color: #212529;
        }
        .action-links .edit:hover {
            background-color: #e0a800;
        }
        .action-links .delete {
            background-color: #dc3545;
            color: #fff;
        }
        .action-links .delete:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>考勤管理</h1>
        <div class="actions">
            <a href="/hr/attendances/add">添加考勤记录</a>
            <a href="/index">返回首页</a>
            <a href="/logout" class="logout">退出登录</a>
        </div>
    </div>

    <div class="content">
        <div class="attendance-table">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>用户ID</th>
                        <th>考勤日期</th>
                        <th>上班时间</th>
                        <th>下班时间</th>
                        <th>状态</th>
                        <th>备注</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${attendances}" var="attendance">
                        <tr>
                            <td>${attendance.id}</td>
                            <td>${attendance.userId}</td>
                            <td><fmt:formatDate value="${attendance.attendanceDate}" pattern="yyyy-MM-dd"/></td>
                            <td><fmt:formatDate value="${attendance.checkInTime}" pattern="HH:mm:ss"/></td>
                            <td><fmt:formatDate value="${attendance.checkOutTime}" pattern="HH:mm:ss"/></td>
                            <td>${attendance.status}</td>
                            <td>${attendance.remark}</td>
                            <td class="action-links">
                                <a href="/hr/attendances/edit/${attendance.id}" class="edit">编辑</a>
                                <a href="/hr/attendances/delete/${attendance.id}" class="delete" onclick="return confirm('确定要删除该考勤记录吗？')">删除</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>