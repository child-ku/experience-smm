<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>培训需求分析</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #007bff;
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
            font-size: 14px;
        }
        .header .user-info a {
            color: white;
            text-decoration: none;
            margin-left: 15px;
        }
        .nav {
            background-color: #343a40;
            color: white;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 5px 10px;
            border-radius: 4px;
        }
        .nav a:hover {
            background-color: #495057;
        }
        .content {
            padding: 20px;
            margin: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .content h2 {
            color: #333;
            margin-bottom: 20px;
        }
        .stats {
            display: flex;
            justify-content: space-around;
            margin-bottom: 30px;
        }
        .stat-item {
            text-align: center;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
            width: 150px;
        }
        .stat-item .stat-number {
            font-size: 24px;
            font-weight: bold;
            color: #007bff;
            margin-bottom: 5px;
        }
        .stat-item .stat-label {
            color: #666;
            font-size: 14px;
        }
        .table-container {
            overflow-x: auto;
            margin-top: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .status-pending {
            color: #ffc107;
            font-weight: bold;
        }
        .status-approved {
            color: #28a745;
            font-weight: bold;
        }
        .status-rejected {
            color: #dc3545;
            font-weight: bold;
        }
        .no-data {
            text-align: center;
            padding: 50px;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>培训需求管理系统</h1>
        <div class="user-info">
            欢迎您，${currentUser.name}（${currentUser.role}）
            <a href="/training-demand-system/logout">退出登录</a>
        </div>
    </div>
    <div class="nav">
        <a href="/training-demand-system/index">首页</a>
        <a href="/training-demand-system/demand/submit">提交需求</a>
        <a href="/training-demand-system/demand/my">我的需求</a>
        <a href="/training-demand-system/demand/approve/list">需求审批</a>
        <a href="/training-demand-system/demand/analysis">需求分析</a>
    </div>
    <div class="content">
        <h2>培训需求分析</h2>
        <div class="stats">
            <div class="stat-item">
                <div class="stat-number">${totalDemands}</div>
                <div class="stat-label">总需求数</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${pendingDemands}</div>
                <div class="stat-label">待审批</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${approvedDemands}</div>
                <div class="stat-label">已批准</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${rejectedDemands}</div>
                <div class="stat-label">已拒绝</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${surveyDemands}</div>
                <div class="stat-label">部门调研</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${individualDemands}</div>
                <div class="stat-label">个人申报</div>
            </div>
        </div>
        <div class="table-container">
            <c:if test="${allDemands.size() == 0}">
                <div class="no-data">没有培训需求数据</div>
            </c:if>
            <c:if test="${allDemands.size() > 0}">
                <table>
                    <thead>
                        <tr>
                            <th>需求类型</th>
                            <th>标题</th>
                            <th>提交部门</th>
                            <th>提交人</th>
                            <th>提交时间</th>
                            <th>状态</th>
                            <th>审批人</th>
                            <th>审批时间</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${allDemands}" var="demand">
                            <tr>
                                <td>
                                    <c:if test="${demand.demandType == 'SURVEY'}">部门需求调研</c:if>
                                    <c:if test="${demand.demandType == 'INDIVIDUAL'}">个人需求申报</c:if>
                                </td>
                                <td>${demand.title}</td>
                                <td>${demand.department}</td>
                                <td>${demand.proposerName}</td>
                                <td><fmt:formatDate value="${demand.proposeTime}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                                <td>
                                    <span class="status-${demand.status.toLowerCase()}">
                                        <c:if test="${demand.status == 'PENDING'}">待审批</c:if>
                                        <c:if test="${demand.status == 'APPROVED'}">已批准</c:if>
                                        <c:if test="${demand.status == 'REJECTED'}">已拒绝</c:if>
                                    </span>
                                </td>
                                <td>${demand.approverName != null ? demand.approverName : '-'}</td>
                                <td>
                                    <c:if test="${demand.approvalTime != null}">
                                        <fmt:formatDate value="${demand.approvalTime}" pattern="yyyy-MM-dd HH:mm:ss" />
                                    </c:if>
                                    <c:if test="${demand.approvalTime == null}">-</c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </div>
    </div>
</body>
</html>
