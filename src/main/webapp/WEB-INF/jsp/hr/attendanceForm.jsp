<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>考勤记录表单</title>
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
        .form-container {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            max-width: 500px;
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
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        .form-group textarea {
            height: 80px;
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
        .form-group .cancel-btn {
            background-color: #6c757d;
        }
        .form-group .cancel-btn:hover {
            background-color: #545b62;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>员工考勤系统</h1>
        <div>
            <a href="${pageContext.request.contextPath}/hr/attendances">考勤列表</a>
            <a href="${pageContext.request.contextPath}/index">首页</a>
            <a href="${pageContext.request.contextPath}/logout">退出登录</a>
        </div>
    </div>
    <div class="content">
        <div class="form-container">
            <h2>${attendance.id == null ? '添加考勤记录' : '编辑考勤记录'}</h2>
            <form action="${attendance.id == null ? pageContext.request.contextPath + '/hr/attendances/add' : pageContext.request.contextPath + '/hr/attendances/edit/' + attendance.id}" method="post">
                <div class="form-group">
                    <label for="userId">员工ID:</label>
                    <input type="number" id="userId" name="userId" value="${attendance.userId}" required>
                </div>
                <div class="form-group">
                    <label for="attendanceDate">日期:</label>
                    <input type="date" id="attendanceDate" name="attendanceDate" value="${attendance.attendanceDate}" required>
                </div>
                <div class="form-group">
                    <label for="checkInTime">上班时间:</label>
                    <input type="time" id="checkInTime" name="checkInTime" value="${attendance.checkInTime}" required>
                </div>
                <div class="form-group">
                    <label for="checkOutTime">下班时间:</label>
                    <input type="time" id="checkOutTime" name="checkOutTime" value="${attendance.checkOutTime}" required>
                </div>
                <div class="form-group">
                    <label for="status">状态:</label>
                    <select id="status" name="status" required>
                        <option value="正常" ${attendance.status == '正常' ? 'selected' : ''}>正常</option>
                        <option value="迟到" ${attendance.status == '迟到' ? 'selected' : ''}>迟到</option>
                        <option value="早退" ${attendance.status == '早退' ? 'selected' : ''}>早退</option>
                        <option value="旷工" ${attendance.status == '旷工' ? 'selected' : ''}>旷工</option>
                        <option value="请假" ${attendance.status == '请假' ? 'selected' : ''}>请假</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="remarks">备注:</label>
                    <textarea id="remarks" name="remarks">${attendance.remarks}</textarea>
                </div>
                <div class="form-group">
                    <button type="submit">保存</button>
                    <a href="${pageContext.request.contextPath}/hr/attendances" class="cancel-btn">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>