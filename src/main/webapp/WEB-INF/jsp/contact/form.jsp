<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${contact.id != null ? '编辑联系人' : '新增联系人'}</title>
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
            max-width: 800px;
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

        .alert-error {
            background: #ffe3e3;
            color: #c92a2a;
            border-color: #ff6b6b;
        }

        .customer-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }

        .customer-info h4 {
            color: #333;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .customer-info p {
            color: #666;
            font-size: 14px;
            margin: 5px 0;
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

        <div class="card">
            <div class="card-header">
                <h2>${contact.id != null ? '编辑联系人' : '新增联系人'}</h2>
                <a href="${pageContext.request.contextPath}/customer/view/${customer.id}" class="btn btn-secondary">返回客户详情</a>
            </div>

            <div class="customer-info">
                <h4>所属客户</h4>
                <p><strong>客户名称:</strong> ${customer.customerName}</p>
                <p><strong>客户类型:</strong> ${customer.customerType} | <strong>行业:</strong> ${customer.industry}</p>
                <p><strong>联系电话:</strong> ${customer.phone} | <strong>邮箱:</strong> ${customer.email}</p>
            </div>

            <form action="${pageContext.request.contextPath}/contact/save" method="post">
                <input type="hidden" name="id" value="${contact.id}">
                <input type="hidden" name="customerId" value="${customer.id}">
                <input type="hidden" name="oldPosition" value="${contact.position}">

                <!-- 基本信息 -->
                <div class="form-section">
                    <h3>基本信息</h3>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>姓名 <span class="required">*</span></label>
                            <input type="text" name="name" value="${contact.name}" required>
                        </div>
                        <div class="form-group">
                            <label>性别</label>
                            <select name="gender">
                                <option value="">请选择</option>
                                <option value="男" ${contact.gender == '男' ? 'selected' : ''}>男</option>
                                <option value="女" ${contact.gender == '女' ? 'selected' : ''}>女</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>职位 <span class="required">*</span></label>
                            <input type="text" name="position" value="${contact.position}" required>
                        </div>
                        <div class="form-group">
                            <label>部门</label>
                            <input type="text" name="department" value="${contact.department}">
                        </div>
                        <div class="form-group">
                            <label>生日</label>
                            <input type="date" name="birthday" value="${contact.birthday != null ? fn:substringBefore(fn:replace(contact.birthday, 'T', ' '), ' ' ) : ''}">
                        </div>
                        <div class="form-group">
                            <label>年龄</label>
                            <input type="number" name="age" value="${contact.age}" min="1" max="150">
                        </div>
                    </div>
                </div>

                <!-- 联系信息 -->
                <div class="form-section">
                    <h3>联系信息</h3>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>办公电话 <span class="required">*</span></label>
                            <input type="tel" name="phone" value="${contact.phone}" required>
                        </div>
                        <div class="form-group">
                            <label>移动电话</label>
                            <input type="tel" name="mobile" value="${contact.mobile}">
                        </div>
                        <div class="form-group">
                            <label>电子邮箱 <span class="required">*</span></label>
                            <input type="email" name="email" value="${contact.email}" required>
                        </div>
                        <div class="form-group">
                            <label>QQ</label>
                            <input type="text" name="qq" value="${contact.qq}">
                        </div>
                        <div class="form-group">
                            <label>微信</label>
                            <input type="text" name="wechat" value="${contact.wechat}">
                        </div>
                        <div class="form-group">
                            <label>传真</label>
                            <input type="text" name="fax" value="${contact.fax}">
                        </div>
                    </div>
                </div>

                <!-- 其他信息 -->
                <div class="form-section">
                    <h3>其他信息</h3>
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label>联系地址</label>
                            <textarea name="address">${contact.address}</textarea>
                        </div>
                        <div class="form-group full-width">
                            <label>备注信息</label>
                            <textarea name="remark">${contact.remark}</textarea>
                        </div>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">保存</button>
                    <a href="${pageContext.request.contextPath}/customer/view/${customer.id}" class="btn btn-secondary">取消</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
