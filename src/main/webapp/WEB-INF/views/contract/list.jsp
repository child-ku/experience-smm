<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同列表</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
        }
        .container {
            padding: 20px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .header h2 {
            margin: 0;
            color: #333;
        }
        .add-btn {
            background-color: #5cb85c;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
        }
        .add-btn:hover {
            background-color: #4cae4c;
        }
        .table-container {
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
        }
        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .table th {
            background-color: #f5f5f5;
            color: #333;
            font-weight: bold;
        }
        .table tr:hover {
            background-color: #f9f9f9;
        }
        .action-buttons {
            display: flex;
            gap: 5px;
        }
        .btn {
            padding: 5px 10px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
        }
        .btn-view {
            background-color: #428bca;
            color: white;
        }
        .btn-edit {
            background-color: #f0ad4e;
            color: white;
        }
        .btn-delete {
            background-color: #d9534f;
            color: white;
        }
        .btn-approve {
            background-color: #5cb85c;
            color: white;
        }
        .btn-submit {
            background-color: #5bc0de;
            color: white;
        }
        .status {
            padding: 3px 8px;
            border-radius: 12px;
            font-size: 12px;
        }
        .status-draft { background-color: #fcf8e3; color: #8a6d3b; }
        .status-approving { background-color: #d9edf7; color: #31708f; }
        .status-effective { background-color: #dff0d8; color: #3c763d; }
        .status-executing { background-color: #d9edf7; color: #31708f; }
        .status-completed { background-color: #dff0d8; color: #3c763d; }
        .status-terminated { background-color: #f2dede; color: #a94442; }
        .status-expired { background-color: #f2dede; color: #a94442; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>合同列表</h2>
            <c:if test="${subject.hasPermission('contract:add')}">
                <a href="${pageContext.request.contextPath}/contract/add" class="add-btn">新建合同</a>
            </c:if>
        </div>
        <div class="table-container">
            <table class="table">
                <thead>
                    <tr>
                        <th>合同编号</th>
                        <th>合同名称</th>
                        <th>合同类型</th>
                        <th>签约对象</th>
                        <th>合同金额</th>
                        <th>签约日期</th>
                        <th>生效日期</th>
                        <th>到期日期</th>
                        <th>状态</th>
                        <th>创建人</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${contracts}" var="contract">
                        <tr>
                            <td>${contract.contractNo}</td>
                            <td>${contract.contractName}</td>
                            <td>${contract.contractType}</td>
                            <td>${contract.counterparty}</td>
                            <td><fmt:formatNumber value="${contract.amount}" type="currency" currencySymbol="¥"/></td>
                            <td><fmt:formatDate value="${contract.signDate}" pattern="yyyy-MM-dd"/></td>
                            <td><fmt:formatDate value="${contract.effectiveDate}" pattern="yyyy-MM-dd"/></td>
                            <td><fmt:formatDate value="${contract.expireDate}" pattern="yyyy-MM-dd"/></td>
                            <td>
                                <span class="status <c:choose>
                                    <c:when test="${contract.status == '草稿'}">status-draft</c:when>
                                    <c:when test="${contract.status == '审批中'}">status-approving</c:when>
                                    <c:when test="${contract.status == '已生效'}">status-effective</c:when>
                                    <c:when test="${contract.status == '执行中'}">status-executing</c:when>
                                    <c:when test="${contract.status == '已完成'}">status-completed</c:when>
                                    <c:when test="${contract.status == '已终止'}">status-terminated</c:when>
                                    <c:when test="${contract.status == '已过期'}">status-expired</c:when>
                                </c:choose>">
                                    ${contract.status}
                                </span>
                            </td>
                            <td>${contract.creator.name}</td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/contract/view/${contract.id}" class="btn btn-view">查看</a>
                                    <c:if test="${subject.hasPermission('contract:edit') and contract.status == '草稿'}">
                                        <a href="${pageContext.request.contextPath}/contract/edit/${contract.id}" class="btn btn-edit">编辑</a>
                                    </c:if>
                                    <c:if test="${subject.hasPermission('contract:edit') and contract.status == '草稿'}">
                                        <a href="${pageContext.request.contextPath}/contract/submit/${contract.id}" class="btn btn-submit">提交审批</a>
                                    </c:if>
                                    <c:if test="${subject.hasPermission('contract:approve') and contract.status == '审批中'}">
                                        <a href="${pageContext.request.contextPath}/contract/approve/${contract.id}" class="btn btn-approve">审批</a>
                                    </c:if>
                                    <c:if test="${subject.hasPermission('contract:delete') and contract.status == '草稿'}">
                                        <a href="${pageContext.request.contextPath}/contract/delete/${contract.id}" class="btn btn-delete" onclick="return confirm('确定要删除该合同吗？')">删除</a>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>