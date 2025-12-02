<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>编辑订单</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .container {
            padding: 20px;
            max-width: 600px;
            margin: 0 auto;
        }
        .page-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        .page-header h2 {
            color: #333;
            font-weight: normal;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #666;
            font-weight: bold;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }
        .form-actions {
            margin-top: 20px;
            display: flex;
            gap: 10px;
        }
        .btn-submit {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        .btn-submit:hover {
            background-color: #0056b3;
        }
        .btn-back {
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 4px;
            font-size: 14px;
        }
        .btn-back:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="page-header">
            <h2>编辑订单</h2>
        </div>
        <form:form modelAttribute="order" action="/order/edit" method="post">
            <form:hidden path="id"/>
            <div class="form-group">
                <label for="customer">客户</label>
                <form:select path="customer.id" id="customer" required="required">
                    <c:forEach items="${customers}" var="customer">
                        <option value="${customer.id}" ${customer.id == order.customer.id ? 'selected' : ''}>${customer.name} - ${customer.phone}</option>
                    </c:forEach>
                </form:select>
            </div>
            <div class="form-group">
                <label for="brand">品牌</label>
                <form:input path="brand" id="brand" required="required" placeholder="请输入品牌"/>
            </div>
            <div class="form-group">
                <label for="quantity">数量</label>
                <form:input path="quantity" id="quantity" type="number" min="1" required="required" placeholder="请输入数量"/>
            </div>
            <div class="form-group">
                <label for="amount">金额</label>
                <form:input path="amount" id="amount" type="number" step="0.01" required="required" placeholder="请输入金额"/>
            </div>
            <div class="form-group">
                <label for="status">状态</label>
                <form:select path="status" id="status" required="required">
                    <c:forEach items="${statuses}" var="status">
                        <option value="${status}" ${status == order.status ? 'selected' : ''}>${status}</option>
                    </c:forEach>
                </form:select>
            </div>
            <div class="form-group">
                <label for="returnBottles">退瓶数量</label>
                <form:input path="returnBottles" id="returnBottles" type="number" min="0" placeholder="请输入退瓶数量"/>
            </div>
            <div class="form-group">
                <label for="exchangeBottles">换瓶数量</label>
                <form:input path="exchangeBottles" id="exchangeBottles" type="number" min="0" placeholder="请输入换瓶数量"/>
            </div>
            <div class="form-group">
                <label for="orderNotes">订单备注</label>
                <form:textarea path="orderNotes" id="orderNotes" placeholder="请输入订单备注"/>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn-submit">保存</button>
                <a href="/order/list" class="btn-back">返回</a>
            </div>
        </form:form>
    </div>
</body>
</html>
