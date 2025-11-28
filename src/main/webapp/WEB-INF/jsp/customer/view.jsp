<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>客户详情</title>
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

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #5a6268;
        }

        .info-section {
            margin-bottom: 30px;
        }

        .info-section h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 16px;
            padding-bottom: 8px;
            border-bottom: 2px solid #667eea;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .info-item {
            display: flex;
            flex-direction: column;
        }

        .info-label {
            font-weight: 500;
            color: #666;
            margin-bottom: 5px;
            font-size: 14px;
        }

        .info-value {
            color: #333;
            font-size: 14px;
        }

        .status-badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
            display: inline-block;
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
            margin-top: 5px;
        }

        .completeness-fill {
            height: 100%;
            background: linear-gradient(90deg, #51cf66, #667eea);
            transition: width 0.3s;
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

        .btn-sm {
            padding: 4px 12px;
            font-size: 12px;
        }

        .empty-state {
            text-align: center;
            padding: 40px;
            color: #999;
        }

        @media (max-width: 768px) {
            .info-grid {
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
        <div class="card">
            <div class="card-header">
                <h2>客户详情</h2>
                <div style="display: flex; gap: 10px;">
                    <a href="${pageContext.request.contextPath}/customer/edit/${customer.id}" class="btn btn-primary">编辑</a>
                    <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-secondary">返回列表</a>
                </div>
            </div>

            <!-- 基本信息 -->
            <div class="info-section">
                <h3>基本信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">客户名称</span>
                        <span class="info-value">${customer.customerName}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">客户类型</span>
                        <span class="info-value">${customer.customerType}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">所属行业</span>
                        <span class="info-value">${customer.industry}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">客户等级</span>
                        <span class="info-value">${customer.customerLevel}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">企业规模</span>
                        <span class="info-value">${customer.companySize}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">成立时间</span>
                        <span class="info-value">
                            <fmt:formatDate value="${customer.establishDate}" pattern="yyyy-MM-dd" />
                        </span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">统一社会信用代码</span>
                        <span class="info-value">${customer.creditCode}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">客户状态</span>
                        <span class="info-value">
                            <span class="status-badge ${customer.status == 1 ? 'status-active' : 'status-inactive'}">
                                ${customer.status == 1 ? '活跃' : '停用'}
                            </span>
                        </span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">信息完善度</span>
                        <div class="completeness-bar">
                            <div class="completeness-fill" style="width: ${customer.infoCompleteRate}%"></div>
                        </div>
                        <small style="color: #666; margin-top: 5px;">${customer.infoCompleteRate}%</small>
                    </div>
                </div>
            </div>

            <!-- 联系信息 -->
            <div class="info-section">
                <h3>联系信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">联系电话</span>
                        <span class="info-value">${customer.phone}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">备用电话</span>
                        <span class="info-value">${customer.phone2}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">电子邮箱</span>
                        <span class="info-value">${customer.email}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">传真</span>
                        <span class="info-value">${customer.fax}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">网站地址</span>
                        <span class="info-value">${customer.website}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">QQ</span>
                        <span class="info-value">${customer.qq}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">微信</span>
                        <span class="info-value">${customer.wechat}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">邮编</span>
                        <span class="info-value">${customer.zipCode}</span>
                    </div>
                </div>
            </div>

            <!-- 地址信息 -->
            <div class="info-section">
                <h3>地址信息</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">省份</span>
                        <span class="info-value">${customer.province}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">城市</span>
                        <span class="info-value">${customer.city}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">区县</span>
                        <span class="info-value">${customer.district}</span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">详细地址</span>
                        <span class="info-value">${customer.address}</span>
                    </div>
                </div>
            </div>

            <!-- 其他信息 -->
            <div class="info-section">
                <h3>其他信息</h3>
                <div class="info-grid">
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">客户简介</span>
                        <span class="info-value">${customer.customerDesc}</span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">备注信息</span>
                        <span class="info-value">${customer.remark}</span>
                    </div>
                </div>
            </div>

            <!-- 联系人信息 -->
            <div class="info-section">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                    <h3>联系人信息</h3>
                    <a href="${pageContext.request.contextPath}/contact/add?customerId=${customer.id}" class="btn btn-success">+ 新增联系人</a>
                </div>
                
                <table>
                    <thead>
                        <tr>
                            <th>姓名</th>
                            <th>职位</th>
                            <th>部门</th>
                            <th>电话</th>
                            <th>邮箱</th>
                            <th>生日</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${empty contacts}">
                            <tr>
                                <td colspan="7" class="empty-state">
                                    暂无联系人信息，点击上方按钮添加
                                </td>
                            </tr>
                        </c:if>
                        <c:if test="${not empty contacts}">
                            <c:forEach items="${contacts}" var="contact">
                                <tr>
                                    <td>${contact.name}</td>
                                    <td>${contact.position}</td>
                                    <td>${contact.department}</td>
                                    <td>${contact.phone}</td>
                                    <td>${contact.email}</td>
                                    <td>
                                        <fmt:formatDate value="${contact.birthday}" pattern="MM月dd日" />
                                    </td>
                                    <td>
                                        <div class="action-buttons">
                                            <a href="${pageContext.request.contextPath}/contact/edit/${contact.id}" class="btn btn-sm btn-primary">编辑</a>
                                            <a href="${pageContext.request.contextPath}/contact/history/${contact.id}" class="btn btn-sm btn-success">历史</a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
