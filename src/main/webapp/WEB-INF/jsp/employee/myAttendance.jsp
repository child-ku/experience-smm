<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的考勤</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f0f0f0;
        }
        .header {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .header a {
            color: white;
            text-decoration: none;
            background-color: #0056b3;
            padding: 5px 10px;
            border-radius: 3px;
            margin-left: 10px;
        }
        .header a:hover {
            background-color: #004085;
        }
        .content {
            padding: 20px;
        }
        .table-container {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .table-container h2 {
            margin-top: 0;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f8f9fa;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>员工考勤系统</h1>
        <div>
            <a href="${pageContext.request.contextPath}/index">首页</a>
            <a href="${pageContext.request.contextPath}/logout">退出登录</a>
        </div>
    </div>
    <div class="content">
        <div class="table-container">
            <h2>我的考勤记录</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>日期</th>
                        <th>上班时间</th>
                        <th>下班时间</th>
                        <th>状态</th>
                        <th>备注</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${attendances}" var="attendance">
                        <tr>
                            <td>${attendance.id}</td>
                            <td>${attendance.attendanceDate}</td>
                            <td>${attendance.checkInTime}</td>
                            <td>${attendance.checkOutTime}</td>
                            <td>${attendance.status}</td>
                            <td>${attendance.remarks}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>