<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑合同</title>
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
            margin-bottom: 20px;
        }
        .header h2 {
            margin: 0;
            color: #333;
        }
        .form-container {
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }
        .form-group {
            flex: 1;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: bold;
        }
        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="date"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .form-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 20px;
        }
        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-primary {
            background-color: #428bca;
            color: white;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-primary:hover {
            background-color: #3071a9;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>编辑合同</h2>
        </div>
        <div class="form-container">
            <form action="${pageContext.request.contextPath}/contract/edit" method="post">
                <input type="hidden" name="id" value="${contract.id}">
                <div class="form-row">
                    <div class="form-group">
                        <label for="contractNo">合同编号</label>
                        <input type="text" id="contractNo" name="contractNo" value="${contract.contractNo}" required>
                    </div>
                    <div class="form-group">
                        <label for="contractName">合同名称</label>
                        <input type="text" id="contractName" name="contractName" value="${contract.contractName}" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="contractType">合同类型</label>
                        <select id="contractType" name="contractType" required>
                            <option value="">请选择</option>
                            <option value="销售合同" <c:if test="${contract.contractType == '销售合同'}">selected</c:if>>销售合同</option>
                            <option value="采购合同" <c:if test="${contract.contractType == '采购合同'}">selected</c:if>>采购合同</option>
                            <option value="服务合同" <c:if test="${contract.contractType == '服务合同'}">selected</c:if>>服务合同</option>
                            <option value="租赁合同" <c:if test="${contract.contractType == '租赁合同'}">selected</c:if>>租赁合同</option>
                            <option value="其他" <c:if test="${contract.contractType == '其他'}">selected</c:if>>其他</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="counterparty">签约对象</label>
                        <input type="text" id="counterparty" name="counterparty" value="${contract.counterparty}" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="amount">合同金额</label>
                        <input type="number" id="amount" name="amount" step="0.01" value="${contract.amount}" required>
                    </div>
                    <div class="form-group">
                        <label for="signDate">签约日期</label>
                        <input type="date" id="signDate" name="signDate" value="<fmt:formatDate value="${contract.signDate}" pattern="yyyy-MM-dd"/>" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="effectiveDate">生效日期</label>
                        <input type="date" id="effectiveDate" name="effectiveDate" value="<fmt:formatDate value="${contract.effectiveDate}" pattern="yyyy-MM-dd"/>" required>
                    </div>
                    <div class="form-group">
                        <label for="expireDate">到期日期</label>
                        <input type="date" id="expireDate" name="expireDate" value="<fmt:formatDate value="${contract.expireDate}" pattern="yyyy-MM-dd"/>" required>
                    </div>
                </div>
                <div class="form-group">
                    <label for="mainClauses">主要条款</label>
                    <textarea id="mainClauses" name="mainClauses">${contract.mainClauses}</textarea>
                </div>
                <div class="form-group">
                    <label for="deliveryContent">交付内容</label>
                    <textarea id="deliveryContent" name="deliveryContent">${contract.deliveryContent}</textarea>
                </div>
                <div class="form-group">
                    <label for="serviceStandard">服务标准</label>
                    <textarea id="serviceStandard" name="serviceStandard">${contract.serviceStandard}</textarea>
                </div>
                <div class="form-group">
                    <label for="liability">违约责任</label>
                    <textarea id="liability" name="liability">${contract.liability}</textarea>
                </div>
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">保存</button>
                    <a href="${pageContext.request.contextPath}/contract/list" class="btn btn-secondary">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>