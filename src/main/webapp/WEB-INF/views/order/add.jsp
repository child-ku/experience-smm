<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>电话接单 - 瓶装水订单管理系统</title>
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
            max-width: 900px;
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

        .form-row-3 {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 20px;
        }

        /* 客户信息展示区域 */
        .customer-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }

        .customer-info h3 {
            color: #333;
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .customer-info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 10px;
        }

        .customer-info-item {
            display: flex;
            flex-direction: column;
            gap: 3px;
        }

        .customer-info-label {
            font-size: 12px;
            color: #999;
            font-weight: 500;
        }

        .customer-info-value {
            font-size: 14px;
            color: #333;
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

        /* 查找客户按钮 */
        .search-customer-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: background 0.3s ease;
            margin-left: 10px;
        }

        .search-customer-btn:hover {
            background: #5568d3;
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

            .form-row,
            .form-row-3 {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .customer-info-grid {
                grid-template-columns: 1fr;
            }

            .form-actions {
                flex-direction: column;
            }

            .submit-btn,
            .cancel-btn {
                width: 100%;
            }

            .search-customer-btn {
                margin-left: 0;
                margin-top: 10px;
                width: 100%;
            }
        }
    </style>
    <script>
        // 查找客户信息
        function searchCustomer() {
            var phone = document.getElementById('customerPhone').value;
            if (!phone) {
                alert('请输入客户手机号码');
                return;
            }
            
            // 发送AJAX请求查找客户
            var xhr = new XMLHttpRequest();
            xhr.open('GET', '${pageContext.request.contextPath}/customer/search?phone=' + encodeURIComponent(phone), true);
            xhr.onreadystatechange = function() {
                if (xhr.readyState == 4 && xhr.status == 200) {
                    var customer = JSON.parse(xhr.responseText);
                    if (customer) {
                        // 填充客户信息
                        document.getElementById('customerId').value = customer.id;
                        document.getElementById('customerName').value = customer.name;
                        document.getElementById('customerAddress').value = customer.address;
                        
                        // 显示客户详细信息
                        var customerInfoHtml = '<h3>客户信息</h3><div class="customer-info-grid">';
                        customerInfoHtml += '<div class="customer-info-item"><span class="customer-info-label">客户姓名</span><span class="customer-info-value">' + customer.name + '</span></div>';
                        customerInfoHtml += '<div class="customer-info-item"><span class="customer-info-label">手机号码</span><span class="customer-info-value">' + customer.phone + '</span></div>';
                        customerInfoHtml += '<div class="customer-info-item"><span class="customer-info-label">详细地址</span><span class="customer-info-value">' + customer.address + '</span></div>';
                        if (customer.floor) {
                            customerInfoHtml += '<div class="customer-info-item"><span class="customer-info-label">楼层</span><span class="customer-info-value">' + customer.floor + '</span></div>';
                        }
                        if (customer.preferredBrand) {
                            customerInfoHtml += '<div class="customer-info-item"><span class="customer-info-label">偏好品牌</span><span class="customer-info-value">' + customer.preferredBrand + '</span></div>';
                        }
                        if (customer.specialRequirements) {
                            customerInfoHtml += '<div class="customer-info-item"><span class="customer-info-label">特殊要求</span><span class="customer-info-value">' + customer.specialRequirements + '</span></div>';
                        }
                        customerInfoHtml += '</div>';
                        document.getElementById('customerInfo').innerHTML = customerInfoHtml;
                    } else {
                        // 客户不存在，可以选择添加新客户
                        if (confirm('该手机号码未找到客户信息，是否添加新客户？')) {
                            window.location.href = '${pageContext.request.contextPath}/customer/add?phone=' + encodeURIComponent(phone);
                        }
                    }
                }
            };
            xhr.send();
        }

        // 订单类型改变时的处理
        function handleOrderTypeChange() {
            var orderType = document.getElementById('orderType').value;
            var purchaseGroup = document.getElementById('purchaseGroup');
            var returnGroup = document.getElementById('returnGroup');
            var exchangeGroup = document.getElementById('exchangeGroup');
            
            // 隐藏所有数量输入框
            purchaseGroup.style.display = 'none';
            returnGroup.style.display = 'none';
            exchangeGroup.style.display = 'none';
            
            // 根据订单类型显示对应的输入框
            if (orderType == 0) { // 订购
                purchaseGroup.style.display = 'block';
            } else if (orderType == 1) { // 退瓶
                returnGroup.style.display = 'block';
            } else if (orderType == 2) { // 换瓶
                exchangeGroup.style.display = 'block';
            }
        }

        // 页面加载完成后初始化
        window.onload = function() {
            // 绑定订单类型改变事件
            document.getElementById('orderType').addEventListener('change', handleOrderTypeChange);
            
            // 初始加载时处理订单类型
            handleOrderTypeChange();
            
            // 绑定查找客户按钮事件
            document.getElementById('searchCustomerBtn').addEventListener('click', searchCustomer);
            
            // 支持回车键查找客户
            document.getElementById('customerPhone').addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    searchCustomer();
                }
            });
        };
    </script>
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
            <a href="${pageContext.request.contextPath}/customer/list" class="menu-item">
                <span class="menu-icon">👥</span>
                <span>客户管理</span>
            </a>
            <a href="${pageContext.request.contextPath}/order/list" class="menu-item active">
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
                <h2>电话接单</h2>
                <a href="${pageContext.request.contextPath}/order/list" class="back-btn">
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
                <form action="${pageContext.request.contextPath}/order/save" method="post">
                    <!-- 客户信息 -->
                    <div class="form-group">
                        <label for="customerPhone">客户手机号码<span class="required">*</span></label>
                        <div style="display: flex; gap: 10px; align-items: center;">
                            <input type="text" id="customerPhone" name="customerPhone" value="${param.phone != null ? param.phone : ''}" required placeholder="请输入客户手机号码">
                            <button type="button" id="searchCustomerBtn" class="search-customer-btn">查找客户</button>
                        </div>
                    </div>

                    <!-- 隐藏字段：客户ID -->
                    <input type="hidden" id="customerId" name="customerId" value="">

                    <!-- 客户信息展示区域 -->
                    <div id="customerInfo" class="customer-info" style="display: none;">
                        <!-- 客户信息将通过JavaScript动态填充 -->
                    </div>

                    <!-- 订单基本信息 -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="orderType">订单类型<span class="required">*</span></label>
                            <select id="orderType" name="orderType" required>
                                <option value="0">订购</option>
                                <option value="1">退瓶</option>
                                <option value="2">换瓶</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="orderSource">订单来源</label>
                            <select id="orderSource" name="orderSource">
                                <option value="0" selected>电话接单</option>
                                <option value="1">自助下单</option>
                            </select>
                        </div>
                    </div>

                    <!-- 数量信息 -->
                    <div id="purchaseGroup" class="form-group">
                        <label for="purchaseQuantity">订购数量（瓶）</label>
                        <input type="number" id="purchaseQuantity" name="purchaseQuantity" min="0" value="0">
                    </div>

                    <div id="returnGroup" class="form-group">
                        <label for="returnQuantity">退瓶数量（个）</label>
                        <input type="number" id="returnQuantity" name="returnQuantity" min="0" value="0">
                    </div>

                    <div id="exchangeGroup" class="form-group">
                        <label for="exchangeQuantity">换瓶数量（个）</label>
                        <input type="number" id="exchangeQuantity" name="exchangeQuantity" min="0" value="0">
                    </div>

                    <!-- 备注信息 -->
                    <div class="form-group">
                        <label for="remark">备注信息</label>
                        <textarea id="remark" name="remark" placeholder="请输入备注信息（如：特殊配送要求等）"></textarea>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="submit-btn">提交订单</button>
                        <a href="${pageContext.request.contextPath}/order/list" class="cancel-btn">取消</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>