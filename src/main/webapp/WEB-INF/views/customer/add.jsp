<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${customer != null ? '编辑客户' : '添加客户'} - 瓶装水订单管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }

        /* 头部样式 */
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-left h1 {
            font-size: 24px;
            font-weight: 600;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* 主容器样式 */
        .main-container {
            display: flex;
            min-height: calc(100vh - 70px);
        }

        /* 侧边栏样式 */
        .sidebar {
            width: 250px;
            background: white;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.05);
            padding: 20px 0;
        }

        .menu-item {
            padding: 15px 30px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #666;
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }

        .menu-item:hover {
            background: #f5f7fa;
            color: #667eea;
            border-left-color: #667eea;
        }

        .menu-item.active {
            background: #f0f2f5;
            color: #667eea;
            border-left-color: #667eea;
            font-weight: 500;
        }

        .menu-icon {
            font-size: 18px;
        }

        /* 主内容区域样式 */
        .content {
            flex: 1;
            padding: 30px;
            overflow-y: auto;
        }

        .content-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .content-header h2 {
            color: #333;
            font-size: 28px;
            font-weight: 600;
        }

        .back-btn {
            background: #f5f7fa;
            color: #666;
            border: 1px solid #ddd;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .back-btn:hover {
            background: #e9ecef;
            border-color: #ccc;
        }

        /* 表单容器样式 */
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            max-width: 800px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #666;
            font-size: 14px;
            font-weight: 500;
        }

        .form-group label .required {
            color: #d32f2f;
            margin-left: 2px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Microsoft YaHei', sans-serif;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.1);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* 表单按钮样式 */
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }

        .submit-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .cancel-btn {
            background: #f5f7fa;
            color: #666;
            border: 1px solid #ddd;
            padding: 12px 30px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .cancel-btn:hover {
            background: #e9ecef;
            border-color: #ccc;
        }

        /* 错误提示样式 */
        .error-message {
            background: #ffebee;
            color: #d32f2f;
            padding: 12px 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            border-left: 4px solid #d32f2f;
            font-size: 14px;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .main-container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 10px 0;
            }

            .menu-item {
                padding: 12px 20px;
            }

            .content {
                padding: 20px;
            }

            .content-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .form-container {
                padding: 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .form-actions {
                flex-direction: column;
            }

            .submit-btn,
            .cancel-btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <!-- 头部 -->
    <div class="header">
        <div class="header-left">
            <h1>瓶装水订单管理系统</h1>
        </div>
        <div class="header-right">
            <div class="user-info">
                <div class="user-avatar">${currentUser.realName != null ? currentUser.realName.substring(0, 1) : currentUser.username.substring(0, 1)}</div>
                <span>${currentUser.realName != null ? currentUser.realName : currentUser.username}</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">退出登录</a>
        </div>
    </div>

    <!-- 主容器 -->
    <div class="main-container">
        <!-- 侧边栏 -->
        <div class="sidebar">
            <a href="${pageContext.request.contextPath}/index" class="menu-item">
                <span class="menu-icon">📊</span>
                <span>系统概览</span>
            </a>
            <a href="${pageContext.request.contextPath}/customer/list" class="menu-item active">
                <span class="menu-icon">👥</span>
                <span>客户管理</span>
            </a>
            <a href="${pageContext.request.contextPath}/order/list" class="menu-item">
                <span class="menu-icon">📝</span>
                <span>订单管理</span>
            </a>
            <a href="${pageContext.request.contextPath}/order/self-order" class="menu-item">
                <span class="menu-icon">🛒</span>
                <span>自助下单</span>
            </a>
        </div>

        <!-- 主内容区域 -->
        <div class="content">
            <div class="content-header">
                <h2>${customer != null ? '编辑客户' : '添加客户'}</h2>
                <a href="${pageContext.request.contextPath}/customer/list" class="back-btn">
                    <span>←</span>
                    <span>返回列表</span>
                </a>
            </div>

            <!-- 错误提示 -->
            <c:if test="${not empty errorMessage}">
                <div class="error-message">${errorMessage}</div>
            </c:if>

            <!-- 表单容器 -->
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/customer/${customer != null ? 'update' : 'save'}" method="post">
                    <!-- 隐藏字段：客户ID（编辑时需要） -->
                    <c:if test="${customer != null}">
                        <input type="hidden" name="id" value="${customer.id}">
                    </c:if>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="name">客户姓名<span class="required">*</span></label>
                            <input type="text" id="name" name="name" value="${customer != null ? customer.name : ''}" required placeholder="请输入客户姓名">
                        </div>

                        <div class="form-group">
                            <label for="phone">手机号码<span class="required">*</span></label>
                            <input type="text" id="phone" name="phone" value="${customer != null ? customer.phone : ''}" required placeholder="请输入手机号码">
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="address">详细地址<span class="required">*</span></label>
                        <input type="text" id="address" name="address" value="${customer != null ? customer.address : ''}" required placeholder="请输入详细地址">
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="floor">楼层</label>
                            <input type="text" id="floor" name="floor" value="${customer != null ? customer.floor : ''}" placeholder="请输入楼层（如：5楼）">
                        </div>

                        <div class="form-group">
                            <label for="preferredBrand">偏好品牌</label>
                            <input type="text" id="preferredBrand" name="preferredBrand" value="${customer != null ? customer.preferredBrand : ''}" placeholder="请输入偏好品牌（如：农夫山泉）">
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="creditLimit">信用额度</label>
                            <input type="number" id="creditLimit" name="creditLimit" value="${customer != null ? customer.creditLimit : '0'}" min="0" step="0.01" placeholder="请输入信用额度">
                        </div>

                        <div class="form-group">
                            <label for="status">状态</label>
                            <select id="status" name="status">
                                <option value="1" ${customer != null && customer.status == 1 ? 'selected' : ''}>启用</option>
                                <option value="0" ${customer != null && customer.status == 0 ? 'selected' : ''}>禁用</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="specialRequirements">特殊要求备注</label>
                        <textarea id="specialRequirements" name="specialRequirements" placeholder="请输入特殊要求（如：只放门口、周末不配送等）">${customer != null ? customer.specialRequirements : ''}</textarea>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="submit-btn">${customer != null ? '保存修改' : '添加客户'}</button>
                        <a href="${pageContext.request.contextPath}/customer/list" class="cancel-btn">取消</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>