<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>客户管理</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 24px;
        }

        .user-info {
            display: flex;
            align-items: center;
        }

        .user-info span {
            margin-right: 20px;
        }

        .user-info a {
            color: white;
            text-decoration: none;
            padding: 5px 15px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 3px;
            transition: background 0.3s;
        }

        .user-info a:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .nav {
            background: white;
            border-bottom: 1px solid #eee;
        }

        .nav-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .nav ul {
            list-style: none;
            display: flex;
        }

        .nav li {
            margin-right: 10px;
        }

        .nav a {
            display: block;
            padding: 15px 20px;
            color: #333;
            text-decoration: none;
            transition: background 0.3s;
        }

        .nav a:hover, .nav a.active {
            background: #f8f9fa;
            color: #667eea;
        }

        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        .card-header h2 {
            color: #333;
            font-size: 20px;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            transition: all 0.3s;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5a6fd8;
        }

        .btn-success {
            background: #51cf66;
            color: white;
        }

        .btn-success:hover {
            background: #40c057;
        }

        .btn-danger {
            background: #ff6b6b;
            color: white;
        }

        .btn-danger:hover {
            background: #fa5252;
        }

        .btn-sm {
            padding: 4px 12px;
            font-size: 12px;
        }

        .search-form {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 5px;
            color: #333;
            font-weight: 500;
        }

        .form-group input, .form-group select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }

        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }

        .search-buttons {
            display: flex;
            gap: 10px;
            align-items: flex-end;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background: #f8f9fa;
            color: #333;
            font-weight: 600;
        }

        tr:hover {
            background: #f8f9fa;
        }

        .action-buttons {
            display: flex;
            gap: 5px;
        }

        .status-badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-active {
            background: #d3f9d8;
            color: #2b8a3e;
        }

        .status-inactive {
            background: #ffe3e3;
            color: #c92a2a;
        }

        .completeness-bar {
            width: 100%;
            height: 8px;
            background: #e9ecef;
            border-radius: 4px;
            overflow: hidden;
        }

        .completeness-fill {
            height: 100%;
            background: linear-gradient(90deg, #51cf66, #667eea);
            transition: width 0.3s;
        }

        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 20px;
        }

        .pagination a {
            padding: 6px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            text-decoration: none;
            color: #333;
            transition: all 0.3s;
        }

        .pagination a:hover, .pagination a.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }

        .alert {
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 20px;
            border: 1px solid transparent;
        }

        .alert-success {
            background: #d3f9d8;
            color: #2b8a3e;
            border-color: #51cf66;
        }

        .alert-error {
            background: #ffe3e3;
            color: #c92a2a;
            border-color: #ff6b6b;
        }

        @media (max-width: 768px) {
            .search-form {
                grid-template-columns: 1fr;
            }

            .card-header {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }

            table {
                font-size: 14px;
            }

            th, td {
                padding: 8px;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <h1>ESMM 客户关系管理系统</h1>
            <div class="user-info">
                <span>欢迎, ${subject.principal.realName}</span>
                <a href="${pageContext.request.contextPath}/logout">退出登录</a>
            </div>
        </div>
    </div>

    <div class="nav">
        <div class="nav-content">
            <ul>
                <li><a href="${pageContext.request.contextPath}/index">首页</a></li>
                <li><a href="${pageContext.request.contextPath}/customer/list" class="active">客户管理</a></li>
            </ul>
        </div>
    </div>

    <div class="container">
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <h2>客户列表</h2>
                <a href="${pageContext.request.contextPath}/customer/add" class="btn btn-primary">+ 新增客户</a>
            </div>

            <form action="${pageContext.request.contextPath}/customer/list" method="get" class="search-form">
                <div class="form-group">
                    <label for="customerName">客户名称</label>
                    <input type="text" id="customerName" name="customerName" value="${param.customerName}" placeholder="请输入客户名称">
                </div>
                <div class="form-group">
                    <label for="customerLevel">客户等级</label>
                    <select id="customerLevel" name="customerLevel">
                        <option value="">全部</option>
                        <option value="VIP" ${param.customerLevel == 'VIP' ? 'selected' : ''}>VIP</option>
                        <option value="重要" ${param.customerLevel == '重要' ? 'selected' : ''}>重要</option>
                        <option value="普通" ${param.customerLevel == '普通' ? 'selected' : ''}>普通</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="industry">所属行业</label>
                    <select id="industry" name="industry">
                        <option value="">全部</option>
                        <c:forEach items="${industries}" var="industry">
                            <option value="${industry.industryName}" ${param.industry == industry.industryName ? 'selected' : ''}>${industry.industryName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="province">省份</label>
                    <input type="text" id="province" name="province" value="${param.province}" placeholder="请输入省份">
                </div>
                <div class="search-buttons">
                    <button type="submit" class="btn btn-primary">查询</button>
                    <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-success">重置</a>
                </div>
            </form>

            <table>
                <thead>
                    <tr>
                        <th>客户名称</th>
                        <th>客户类型</th>
                        <th>行业</th>
                        <th>等级</th>
                        <th>规模</th>
                        <th>地区</th>
                        <th>联系电话</th>
                        <th>信息完善度</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty customers}">
                        <tr>
                            <td colspan="10" style="text-align: center; padding: 40px; color: #999;">
                                暂无客户数据
                            </td>
                        </tr>
                    </c:if>
                    <c:if test="${not empty customers}">
                        <c:forEach items="${customers}" var="customer">
                            <tr>
                                <td>${customer.customerName}</td>
                                <td>${customer.customerType}</td>
                                <td>${customer.industry}</td>
                                <td>${customer.customerLevel}</td>
                                <td>${customer.companySize}</td>
                                <td>${customer.province}${customer.city}</td>
                                <td>${customer.phone}</td>
                                <td>
                                    <div class="completeness-bar">
                                        <div class="completeness-fill" style="width: ${customer.infoCompleteRate}%"></div>
                                    </div>
                                    <small style="color: #666;">${customer.infoCompleteRate}%</small>
                                </td>
                                <td>
                                    <span class="status-badge ${customer.status == 1 ? 'status-active' : 'status-inactive'}">
                                        ${customer.status == 1 ? '活跃' : '停用'}
                                    </span>
                                </td>
                                <td>
                                    <div class="action-buttons">
                                        <a href="${pageContext.request.contextPath}/customer/view/${customer.id}" class="btn btn-sm btn-primary">查看</a>
                                        <a href="${pageContext.request.contextPath}/customer/edit/${customer.id}" class="btn btn-sm btn-success">编辑</a>
                                        <a href="javascript:void(0);" onclick="deleteCustomer(${customer.id})" class="btn btn-sm btn-danger">删除</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        function deleteCustomer(id) {
            if (confirm('确定要删除该客户吗？此操作不可撤销！')) {
                window.location.href = '${pageContext.request.contextPath}/customer/delete/' + id;
            }
        }
    </script>
</body>
</html>
