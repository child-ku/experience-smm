<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>合同详情</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
        }
        .container {
            padding: 20px;
            max-width: 1000px;
            margin: 0 auto;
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
        .back-btn {
            background-color: #6c757d;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
        }
        .back-btn:hover {
            background-color: #5a6268;
        }
        .contract-info {
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin-bottom: 20px;
        }
        .info-row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }
        .info-group {
            flex: 1;
        }
        .info-group label {
            display: block;
            margin-bottom: 5px;
            color: #666;
            font-weight: bold;
        }
        .info-group .value {
            color: #333;
        }
        .info-group textarea {
            width: 100%;
            min-height: 100px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            resize: vertical;
            background-color: #f8f9fa;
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
        .section {
            margin-top: 30px;
        }
        .section h3 {
            color: #428bca;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }
        .approval-item {
            background-color: #f8f9fa;
            padding: 10px;
            margin-bottom: 10px;
            border-radius: 3px;
        }
        .approval-item .approver {
            font-weight: bold;
            margin-bottom: 5px;
        }
        .approval-item .comment {
            margin-top: 5px;
            font-style: italic;
        }
        .attachment-item {
            background-color: #f8f9fa;
            padding: 10px;
            margin-bottom: 10px;
            border-radius: 3px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .attachment-item .filename {
            font-weight: bold;
        }
        .download-btn {
            background-color: #428bca;
            color: white;
            padding: 5px 10px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
        }
        .download-btn:hover {
            background-color: #3071a9;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>合同详情</h2>
            <a href="${pageContext.request.contextPath}/contract/list" class="back-btn">返回列表</a>
        </div>
        <div class="contract-info">
            <div class="info-row">
                <div class="info-group">
                    <label>合同编号</label>
                    <div class="value">${contract.contractNo}</div>
                </div>
                <div class="info-group">
                    <label>合同名称</label>
                    <div class="value">${contract.contractName}</div>
                </div>
            </div>
            <div class="info-row">
                <div class="info-group">
                    <label>合同类型</label>
                    <div class="value">${contract.contractType}</div>
                </div>
                <div class="info-group">
                    <label>签约对象</label>
                    <div class="value">${contract.counterparty}</div>
                </div>
            </div>
            <div class="info-row">
                <div class="info-group">
                    <label>合同金额</label>
                    <div class="value"><fmt:formatNumber value="${contract.amount}" type="currency" currencySymbol="¥"/></div>
                </div>
                <div class="info-group">
                    <label>状态</label>
                    <div class="value">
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
                    </div>
                </div>
            </div>
            <div class="info-row">
                <div class="info-group">
                    <label>签约日期</label>
                    <div class="value"><fmt:formatDate value="${contract.signDate}" pattern="yyyy-MM-dd"/></div>
                </div>
                <div class="info-group">
                    <label>生效日期</label>
                    <div class="value"><fmt:formatDate value="${contract.effectiveDate}" pattern="yyyy-MM-dd"/></div>
                </div>
            </div>
            <div class="info-row">
                <div class="info-group">
                    <label>到期日期</label>
                    <div class="value"><fmt:formatDate value="${contract.expireDate}" pattern="yyyy-MM-dd"/></div>
                </div>
                <div class="info-group">
                    <label>创建人</label>
                    <div class="value">${contract.creator.name} (${contract.creator.department})</div>
                </div>
            </div>
            <div class="info-group">
                <label>主要条款</label>
                <textarea readonly>${contract.mainClauses}</textarea>
            </div>
            <div class="info-group">
                <label>交付内容</label>
                <textarea readonly>${contract.deliveryContent}</textarea>
            </div>
            <div class="info-group">
                <label>服务标准</label>
                <textarea readonly>${contract.serviceStandard}</textarea>
            </div>
            <div class="info-group">
                <label>违约责任</label>
                <textarea readonly>${contract.liability}</textarea>
            </div>
        </div>
        <div class="contract-info">
            <div class="section">
                <h3>审批记录</h3>
                <c:if test="${empty contract.approvals}">
                    <p>暂无审批记录</p>
                </c:if>
                <c:forEach items="${contract.approvals}" var="approval">
                    <div class="approval-item">
                        <div class="approver">${approval.approver.name} (${approval.approver.role})</div>
                        <div>审批结果：${approval.result}</div>
                        <div>审批时间：<fmt:formatDate value="${approval.approvalDate}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                        <div class="comment">备注：${approval.comment}</div>
                    </div>
                </c:forEach>
            </div>
        </div>
        <div class="contract-info">
            <div class="section">
                <h3>合同附件</h3>
                <c:if test="${empty contract.attachments}">
                    <p>暂无附件</p>
                </c:if>
                <c:forEach items="${contract.attachments}" var="attachment">
                    <div class="attachment-item">
                        <div>
                            <div class="filename">${attachment.originalFilename}</div>
                            <div>上传人：${attachment.uploader.name} | 上传时间：<fmt:formatDate value="${attachment.uploadTime}" pattern="yyyy-MM-dd HH:mm:ss"/></div>
                        </div>
                        <a href="${pageContext.request.contextPath}/contract/download/${attachment.id}" class="download-btn">下载</a>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</body>
</html>