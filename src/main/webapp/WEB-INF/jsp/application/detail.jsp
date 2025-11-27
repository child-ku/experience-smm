<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>领用申请详情 - 企业固定资产管理系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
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
            margin-left: 20px;
        }
        .content {
            padding: 20px;
            max-width: 600px;
            margin: 0 auto;
        }
        .detail-item {
            margin-bottom: 15px;
        }
        .detail-item label {
            display: inline-block;
            width: 120px;
            font-weight: bold;
        }
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            text-decoration: none;
            color: #007bff;
        }
        .action-buttons {
            margin-top: 20px;
        }
        .action-buttons a {
            display: inline-block;
            padding: 10px 20px;
            margin-right: 10px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
        }
        .approve-btn {
            background-color: #28a745;
        }
        .approve-btn:hover {
            background-color: #218838;
        }
        .reject-btn {
            background-color: #dc3545;
        }
        .reject-btn:hover {
            background-color: #c82333;
        }
        .issue-btn {
            background-color: #007bff;
        }
        .issue-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>企业固定资产管理系统</h1>
        <div>
            <a href="/index">首页</a>
            <a href="/asset/list">资产管理</a>
            <a href="/application/list">领用管理</a>
            <a href="/logout">退出登录</a>
        </div>
    </div>
    <div class="content">
        <a href="/application/list" class="back-link">返回领用申请列表</a>
        <h2>领用申请详情</h2>
        <div class="detail-item">
            <label>申请单号：</label>
            <span>${application.id}</span>
        </div>
        <div class="detail-item">
            <label>资产名称：</label>
            <span>${application.asset.name}</span>
        </div>
        <div class="detail-item">
            <label>申请人：</label>
            <span>${application.applicant.realName}</span>
        </div>
        <div class="detail-item">
            <label>申请日期：</label>
            <span><fmt:formatDate value="${application.applicationDate}" pattern="yyyy-MM-dd"/></span>
        </div>
        <div class="detail-item">
            <label>申请原因：</label>
            <span>${application.reason}</span>
        </div>
        <div class="detail-item">
            <label>状态：</label>
            <span>
                <c:choose>
                    <c:when test="${application.status == 'pending'}">待审批</c:when>
                    <c:when test="${application.status == 'approved'}">已审批</c:when>
                    <c:when test="${application.status == 'rejected'}">已拒绝</c:when>
                    <c:when test="${application.status == 'issued'}">已发放</c:when>
                </c:choose>
            </span>
        </div>
        <c:if test="${application.approver != null}">
            <div class="detail-item">
                <label>审批人：</label>
                <span>${application.approver.realName}</span>
            </div>
            <div class="detail-item">
                <label>审批日期：</label>
                <span><fmt:formatDate value="${application.approvalDate}" pattern="yyyy-MM-dd"/></span>
            </div>
            <div class="detail-item">
                <label>审批意见：</label>
                <span>${application.approvalComment}</span>
            </div>
        </c:if>
        <c:if test="${application.issuer != null}">
            <div class="detail-item">
                <label>发放人：</label>
                <span>${application.issuer.realName}</span>
            </div>
            <div class="detail-item">
                <label>发放日期：</label>
                <span><fmt:formatDate value="${application.issueDate}" pattern="yyyy-MM-dd"/></span>
            </div>
        </c:if>
        <div class="action-buttons">
            <c:if test="${application.status == 'pending'}">
                <a href="/application/approve/${application.id}" class="approve-btn">审批通过</a>
                <a href="/application/reject/${application.id}" class="reject-btn">拒绝申请</a>
            </c:if>
            <c:if test="${application.status == 'approved'}">
                <a href="/application/issue/${application.id}" class="issue-btn">发放资产</a>
            </c:if>
        </div>
    </div>
</body>
</html>
