<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${customer.id != null ? '编辑客户' : '新增客户'}</title>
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

        .form-section {
            margin-bottom: 30px;
        }

        .form-section h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 16px;
            padding-bottom: 8px;
            border-bottom: 2px solid #667eea;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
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

        .form-group label .required {
            color: #ff6b6b;
        }

        .form-group input, .form-group select, .form-group textarea {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            font-family: inherit;
        }

        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .alert {
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 20px;
            border: 1px solid transparent;
        }

        .alert-warning {
            background: #fff3cd;
            color: #856404;
            border-color: #ffeaa7;
        }

        .alert-error {
            background: #ffe3e3;
            color: #c92a2a;
            border-color: #ff6b6b;
        }

        .duplicate-warning {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 20px;
        }

        .duplicate-warning h4 {
            color: #856404;
            margin-bottom: 10px;
        }

        .duplicate-list {
            list-style: none;
            padding-left: 0;
        }

        .duplicate-list li {
            padding: 5px 0;
            border-bottom: 1px solid #ffeaa7;
        }

        .duplicate-list li:last-child {
            border-bottom: none;
        }

        .form-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }

        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .card-header {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }

            .form-actions {
                flex-direction: column;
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
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <c:if test="${not empty potentialDuplicates}">
            <div class="duplicate-warning">
                <h4>⚠️ 检测到潜在重复客户</h4>
                <p style="margin-bottom: 10px; color: #856404;">以下客户可能与您要添加的客户重复，请确认：</p>
                <ul class="duplicate-list">
                    <c:forEach items="${potentialDuplicates}" var="duplicate">
                        <li>
                            <strong>${duplicate.customerName}</strong> - ${duplicate.phone} - ${duplicate.email}
                        </li>
                    </c:forEach>
                </ul>
                <p style="margin-top: 10px; font-size: 14px; color: #856404;">
                    如果确认要继续添加，请点击"保存"按钮。
                </p>
            </div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <h2>${customer.id != null ? '编辑客户' : '新增客户'}</h2>
                <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-secondary">返回列表</a>
            </div>

            <form action="${pageContext.request.contextPath}/customer/save" method="post">
                <input type="hidden" name="id" value="${customer.id}">

                <!-- 基本信息 -->
                <div class="form-section">
                    <h3>基本信息</h3>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>客户名称 <span class="required">*</span></label>
                            <input type="text" name="customerName" value="${customer.customerName}" required>
                        </div>
                        <div class="form-group">
                            <label>客户类型 <span class="required">*</span></label>
                            <select name="customerType" required>
                                <option value="">请选择</option>
                                <c:forEach items="${customerTypes}" var="type">
                                    <option value="${type.typeName}" ${customer.customerType == type.typeName ? 'selected' : ''}>${type.typeName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>所属行业 <span class="required">*</span></label>
                            <select name="industry" required>
                                <option value="">请选择</option>
                                <c:forEach items="${industries}" var="industry">
                                    <option value="${industry.industryName}" ${customer.industry == industry.industryName ? 'selected' : ''}>${industry.industryName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>客户等级 <span class="required">*</span></label>
                            <select name="customerLevel" required>
                                <option value="">请选择</option>
                                <option value="VIP" ${customer.customerLevel == 'VIP' ? 'selected' : ''}>VIP</option>
                                <option value="重要" ${customer.customerLevel == '重要' ? 'selected' : ''}>重要</option>
                                <option value="普通" ${customer.customerLevel == '普通' ? 'selected' : ''}>普通</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>企业规模</label>
                            <input type="text" name="companySize" value="${customer.companySize}" placeholder="如：50-100人">
                        </div>
                        <div class="form-group">
                            <label>成立时间</label>
                            <input type="date" name="establishDate" value="${customer.establishDate != null ? fn:substringBefore(fn:replace(customer.establishDate, 'T', ' '), ' ' ) : ''}">
                        </div>
                        <div class="form-group">
                            <label>统一社会信用代码</label>
                            <input type="text" name="creditCode" value="${customer.creditCode}" placeholder="18位统一社会信用代码">
                        </div>
                        <div class="form-group">
                            <label>客户状态 <span class="required">*</span></label>
                            <select name="status" required>
                                <option value="1" ${customer.status == 1 ? 'selected' : ''}>活跃</option>
                                <option value="0" ${customer.status == 0 ? 'selected' : ''}>停用</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- 联系信息 -->
                <div class="form-section">
                    <h3>联系信息</h3>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>联系电话 <span class="required">*</span></label>
                            <input type="tel" name="phone" value="${customer.phone}" required>
                        </div>
                        <div class="form-group">
                            <label>备用电话</label>
                            <input type="tel" name="phone2" value="${customer.phone2}">
                        </div>
                        <div class="form-group">
                            <label>电子邮箱 <span class="required">*</span></label>
                            <input type="email" name="email" value="${customer.email}" required>
                        </div>
                        <div class="form-group">
                            <label>传真</label>
                            <input type="text" name="fax" value="${customer.fax}">
                        </div>
                        <div class="form-group">
                            <label>网站地址</label>
                            <input type="url" name="website" value="${customer.website}" placeholder="http://">
                        </div>
                        <div class="form-group">
                            <label>QQ</label>
                            <input type="text" name="qq" value="${customer.qq}">
                        </div>
                        <div class="form-group">
                            <label>微信</label>
                            <input type="text" name="wechat" value="${customer.wechat}">
                        </div>
                        <div class="form-group">
                            <label>邮编</label>
                            <input type="text" name="zipCode" value="${customer.zipCode}" placeholder="6位邮编">
                        </div>
                    </div>
                </div>

                <!-- 地址信息 -->
                <div class="form-section">
                    <h3>地址信息</h3>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>省份</label>
                            <input type="text" name="province" value="${customer.province}">
                        </div>
                        <div class="form-group">
                            <label>城市</label>
                            <input type="text" name="city" value="${customer.city}">
                        </div>
                        <div class="form-group">
                            <label>区县</label>
                            <input type="text" name="district" value="${customer.district}">
                        </div>
                        <div class="form-group full-width">
                            <label>详细地址 <span class="required">*</span></label>
                            <textarea name="address" required>${customer.address}</textarea>
                        </div>
                    </div>
                </div>

                <!-- 其他信息 -->
                <div class="form-section">
                    <h3>其他信息</h3>
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label>客户简介</label>
                            <textarea name="customerDesc">${customer.customerDesc}</textarea>
                        </div>
                        <div class="form-group full-width">
                            <label>备注信息</label>
                            <textarea name="remark">${customer.remark}</textarea>
                        </div>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">保存</button>
                    <a href="${pageContext.request.contextPath}/customer/list" class="btn btn-secondary">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
