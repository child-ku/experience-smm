<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>${attendance.id == null ? '添加考勤记录' : '编辑考勤记录'}</title>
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
        .header .actions a {
            padding: 8px 16px;
            background-color: #6c757d;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }
        .header .actions a:hover {
            background-color: #5a6268;
        }
        .content {
            padding: 20px;
            max-width: 600px;
            margin: 0 auto;
        }
        .attendance-form {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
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
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }
        .form-group button {
            padding: 10px 20px;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            margin-right: 10px;
        }
        .form-group button:hover {
            background-color: #0056b3;
        }
        .form-group .cancel-btn {
            background-color: #6c757d;
        }
        .form-group .cancel-btn:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>${attendance.id == null ? '添加考勤记录' : '编辑考勤记录'}</h1>
        <div class="actions">
            <a href="/hr/attendances">返回考勤列表</a>
        </div>
    </div>

    <div class="content">
        <div class="attendance-form">
            <form action="/hr/attendances/save" method="post">
                <input type="hidden" name="id" value="${attendance.id}">
                <div class="form-group">
                    <label for="userId">员工:</label>
                    <select id="userId" name="userId" required>
                        <c:forEach items="${users}" var="user">
                            <option value="${user.id}" ${attendance.userId == user.id ? 'selected' : ''}>${user.name} (${user.username})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="attendanceDate">考勤日期:</label>
                    <input type="date" id="attendanceDate" name="attendanceDate" value="<fmt:formatDate value="${attendance.attendanceDate}" pattern="yyyy-MM-dd"/>" required>
                </div>
                <div class="form-group">
                    <label for="checkInTime">上班时间:</label>
                    <input type="time" id="checkInTime" name="checkInTime" value="<fmt:formatDate value="${attendance.checkInTime}" pattern="HH:mm"/>" required>
                </div>
                <div class="form-group">
                    <label for="checkOutTime">下班时间:</label>
                    <input type="time" id="checkOutTime" name="checkOutTime" value="<fmt:formatDate value="${attendance.checkOutTime}" pattern="HH:mm"/>" required>
                </div>
                <div class="form-group">
                    <label for="status">状态:</label>
                    <select id="status" name="status" required>
                        <option value="present" ${attendance.status == 'present' || attendance.status == null ? 'selected' : ''}>正常出勤</option>
                        <option value="absent" ${attendance.status == 'absent' ? 'selected' : ''}>缺勤</option>
                        <option value="late" ${attendance.status == 'late' ? 'selected' : ''}>迟到</option>
                        <option value="early_leave" ${attendance.status == 'early_leave' ? 'selected' : ''}>早退</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="remark">备注:</label>
                    <textarea id="remark" name="remark">${attendance.remark}</textarea>
                </div>
                <div class="form-group">
                    <button type="submit">保存</button>
                    <a href="/hr/attendances" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>