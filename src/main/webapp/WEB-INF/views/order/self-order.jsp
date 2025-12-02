<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>自助下单 - 瓶装水订单管理系统</title>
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

        .login-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: background 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .login-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* 主容器样式 */
        .main-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 70px);
            padding: 20px;
        }

        /* 下单表单容器 */
        .order-form-container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
            max-width: 600px;
            width: 100%;
        }

        .order-form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .order-form-header h2 {
            color: #333;
            font-size: 32px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .order-form-header p {
            color: #999;
            font-size: 16px;
        }

        /* 表单样式 */
        .form-group {
            margin-bottom: 25px;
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
            padding: 12px 15px;
            border: 2px solid #e9ecef;
            border-radius: 8px;
            font-size: 14px;
            font-family: 'Microsoft YaHei', sans-serif;
            transition: all 0.3s ease;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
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

        /* 订单类型选择 */
        .order-type-selector {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-bottom: 25px;
        }

        .order-type-option {
            border: 2px solid #e9ecef;
            border-radius: 10px;
            padding: 15px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .order-type-option:hover {
            border-color: #667eea;
            background: #f8f9ff;
        }

        .order-type-option.selected {
            border-color: #667eea;
            background: #f0f2ff;
        }

        .order-type-icon {
            font-size: 24px;
            margin-bottom: 8px;
        }

        .order-type-label {
            color: #333;
            font-size: 14px;
            font-weight: 500;
        }

        /* 数量输入区域 */
        .quantity-input-group {
            display: flex;
            align-items: center;
            gap: 10px;
            background: #f8f9fa;
            padding: 5px;
            border-radius: 8px;
            border: 2px solid #e9ecef;
        }

        .quantity-btn {
            width: 35px;
            height: 35px;
            border: none;
            border-radius: 6px;
            background: #667eea;
            color: white;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .quantity-btn:hover {
            background: #5568d3;
            transform: scale(1.05);
        }

        .quantity-input {
            flex: 1;
            text-align: center;
            border: none;
            background: transparent;
            font-size: 16px;
            font-weight: 500;
            color: #333;
        }

        .quantity-input:focus {
            outline: none;
        }

        /* 价格信息 */
        .price-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            border-left: 4px solid #667eea;
        }

        .price-info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .price-info-row:last-child {
            margin-bottom: 0;
            padding-top: 8px;
            border-top: 1px solid #e9ecef;
            font-weight: 600;
            font-size: 16px;
        }

        .price-label {
            color: #666;
        }

        .price-value {
            color: #333;
        }

        /* 表单按钮 */
        .form-actions {
            margin-top: 30px;
        }

        .submit-btn {
            width: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 15px;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        /* 错误提示 */
        .error-message {
            background: #ffebee;
            color: #d32f2f;
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #d32f2f;
            font-size: 14px;
        }

        /* 成功提示 */
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #28a745;
            font-size: 14px;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .header {
                padding: 15px 20px;
            }

            .header-left h1 {
                font-size: 20px;
            }

            .main-container {
                padding: 15px;
            }

            .order-form-container {
                padding: 25px;
            }

            .order-form-header h2 {
                font-size: 26px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .order-type-selector {
                grid-template-columns: repeat(3, 1fr);
                gap: 10px;
            }

            .order-type-option {
                padding: 12px;
            }

            .order-type-icon {
                font-size: 20px;
            }

            .order-type-label {
                font-size: 12px;
            }
        }
    </style>
    <script>
        // 订单类型
        var orderType = 0; // 0: 订购, 1: 退瓶, 2: 换瓶
        
        // 价格设置（可根据实际情况调整）
        var prices = {
            purchase: 10.00, // 每瓶价格
            return: 2.00, // 每个空瓶退款
            exchange: 8.00 // 每个空瓶换瓶价格
        };

        // 初始化订单类型选择
        function initOrderTypeSelector() {
            var options = document.querySelectorAll('.order-type-option');
            options.forEach(function(option, index) {
                option.addEventListener('click', function() {
                    // 移除所有选中状态
                    options.forEach(function(opt) {
                        opt.classList.remove('selected');
                    });
                    // 添加当前选中状态
                    this.classList.add('selected');
                    // 设置订单类型
                    orderType = index;
                    // 更新表单显示
                    updateFormDisplay();
                });
            });
        }

        // 更新表单显示
        function updateFormDisplay() {
            var purchaseSection = document.getElementById('purchaseSection');
            var returnSection = document.getElementById('returnSection');
            var exchangeSection = document.getElementById('exchangeSection');
            
            // 隐藏所有数量输入区域
            purchaseSection.style.display = 'none';
            returnSection.style.display = 'none';
            exchangeSection.style.display = 'none';
            
            // 根据订单类型显示对应的输入区域
            if (orderType == 0) { // 订购
                purchaseSection.style.display = 'block';
            } else if (orderType == 1) { // 退瓶
                returnSection.style.display = 'block';
            } else if (orderType == 2) { // 换瓶
                exchangeSection.style.display = 'block';
            }
            
            // 更新价格信息
            updatePriceInfo();
        }

        // 数量增减功能
        function setupQuantityControls() {
            // 订购数量
            setupQuantityControl('purchaseQuantity', 'purchaseQuantityBtnMinus', 'purchaseQuantityBtnPlus');
            // 退瓶数量
            setupQuantityControl('returnQuantity', 'returnQuantityBtnMinus', 'returnQuantityBtnPlus');
            // 换瓶数量
            setupQuantityControl('exchangeQuantity', 'exchangeQuantityBtnMinus', 'exchangeQuantityBtnPlus');
        }

        function setupQuantityControl(inputId, minusBtnId, plusBtnId) {
            var input = document.getElementById(inputId);
            var minusBtn = document.getElementById(minusBtnId);
            var plusBtn = document.getElementById(plusBtnId);
            
            minusBtn.addEventListener('click', function() {
                var value = parseInt(input.value) || 0;
                if (value > 0) {
                    input.value = value - 1;
                    updatePriceInfo();
                }
            });
            
            plusBtn.addEventListener('click', function() {
                var value = parseInt(input.value) || 0;
                input.value = value + 1;
                updatePriceInfo();
            });
            
            input.addEventListener('input', function() {
                var value = parseInt(this.value) || 0;
                if (value < 0) {
                    this.value = 0;
                }
                updatePriceInfo();
            });
        }

        // 更新价格信息
        function updatePriceInfo() {
            var priceInfoHtml = '';
            var totalAmount = 0;
            
            if (orderType == 0) { // 订购
                var purchaseQuantity = parseInt(document.getElementById('purchaseQuantity').value) || 0;
                var purchaseAmount = purchaseQuantity * prices.purchase;
                totalAmount = purchaseAmount;
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">订购数量：</span>';
                priceInfoHtml += '<span class="price-value">' + purchaseQuantity + ' 瓶</span>';
                priceInfoHtml += '</div>';
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">单价：</span>';
                priceInfoHtml += '<span class="price-value">¥' + prices.purchase.toFixed(2) + '/瓶</span>';
                priceInfoHtml += '</div>';
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">订购金额：</span>';
                priceInfoHtml += '<span class="price-value">¥' + purchaseAmount.toFixed(2) + '</span>';
                priceInfoHtml += '</div>';
            } else if (orderType == 1) { // 退瓶
                var returnQuantity = parseInt(document.getElementById('returnQuantity').value) || 0;
                var returnAmount = returnQuantity * prices.return;
                totalAmount = -returnAmount; // 退瓶为负数
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">退瓶数量：</span>';
                priceInfoHtml += '<span class="price-value">' + returnQuantity + ' 个</span>';
                priceInfoHtml += '</div>';
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">退瓶单价：</span>';
                priceInfoHtml += '<span class="price-value">¥' + prices.return.toFixed(2) + '/个</span>';
                priceInfoHtml += '</div>';
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">退款金额：</span>';
                priceInfoHtml += '<span class="price-value">¥' + returnAmount.toFixed(2) + '</span>';
                priceInfoHtml += '</div>';
            } else if (orderType == 2) { // 换瓶
                var exchangeQuantity = parseInt(document.getElementById('exchangeQuantity').value) || 0;
                var exchangeAmount = exchangeQuantity * prices.exchange;
                totalAmount = exchangeAmount;
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">换瓶数量：</span>';
                priceInfoHtml += '<span class="price-value">' + exchangeQuantity + ' 个</span>';
                priceInfoHtml += '</div>';
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">换瓶单价：</span>';
                priceInfoHtml += '<span class="price-value">¥' + prices.exchange.toFixed(2) + '/个</span>';
                priceInfoHtml += '</div>';
                
                priceInfoHtml += '<div class="price-info-row">';
                priceInfoHtml += '<span class="price-label">换瓶金额：</span>';
                priceInfoHtml += '<span class="price-value">¥' + exchangeAmount.toFixed(2) + '</span>';
                priceInfoHtml += '</div>';
            }
            
            // 总金额
            priceInfoHtml += '<div class="price-info-row">';
            priceInfoHtml += '<span class="price-label">订单总金额：</span>';
            priceInfoHtml += '<span class="price-value">¥' + totalAmount.toFixed(2) + '</span>';
            priceInfoHtml += '</div>';
            
            // 更新价格信息显示
            document.getElementById('priceInfo').innerHTML = priceInfoHtml;
            
            // 设置隐藏字段总金额
            document.getElementById('totalAmount').value = totalAmount.toFixed(2);
        }

        // 表单提交前验证
        function validateForm() {
            // 验证客户姓名
            var name = document.getElementById('name').value;
            if (!name.trim()) {
                alert('请输入客户姓名');
                return false;
            }
            
            // 验证手机号码
            var phone = document.getElementById('phone').value;
            if (!phone.trim()) {
                alert('请输入手机号码');
                return false;
            }
            var phoneRegex = /^1[3-9]\d{9}$/;
            if (!phoneRegex.test(phone)) {
                alert('请输入正确的手机号码');
                return false;
            }
            
            // 验证地址
            var address = document.getElementById('address').value;
            if (!address.trim()) {
                alert('请输入详细地址');
                return false;
            }
            
            // 验证数量
            var quantity = 0;
            if (orderType == 0) {
                quantity = parseInt(document.getElementById('purchaseQuantity').value) || 0;
            } else if (orderType == 1) {
                quantity = parseInt(document.getElementById('returnQuantity').value) || 0;
            } else if (orderType == 2) {
                quantity = parseInt(document.getElementById('exchangeQuantity').value) || 0;
            }
            
            if (quantity <= 0) {
                alert('请输入有效的数量');
                return false;
            }
            
            return true;
        }

        // 页面加载完成后初始化
        window.onload = function() {
            // 初始化订单类型选择
            initOrderTypeSelector();
            
            // 初始化数量控制
            setupQuantityControls();
            
            // 初始更新表单显示
            updateFormDisplay();
            
            // 绑定表单提交事件
            var form = document.getElementById('orderForm');
            form.addEventListener('submit', function(e) {
                if (!validateForm()) {
                    e.preventDefault();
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
            <a href="${pageContext.request.contextPath}/login" class="login-btn">管理员登录</a>
        </div>
    </div>

    <!-- 主容器 -->
    <div class="main-container">
        <!-- 下单表单容器 -->
        <div class="order-form-container">
            <div class="order-form-header">
                <h2>自助下单</h2>
                <p>快速便捷的瓶装水订购服务</p>
            </div>

            <!-- 错误提示 -->
            <c:if test="${not empty errorMessage}">
                <div class="error-message">${errorMessage}</div>
            </c:if>

            <!-- 成功提示 -->
            <c:if test="${not empty successMessage}">
                <div class="success-message">${successMessage}</div>
            </c:if>

            <!-- 下单表单 -->
            <form id="orderForm" action="${pageContext.request.contextPath}/order/self-order-submit" method="post">
                <!-- 客户基本信息 -->
                <div class="form-group">
                    <label for="name">客户姓名<span class="required">*</span></label>
                    <input type="text" id="name" name="name" value="${param.name != null ? param.name : ''}" required placeholder="请输入客户姓名">
                </div>

                <div class="form-group">
                    <label for="phone">手机号码<span class="required">*</span></label>
                    <input type="text" id="phone" name="phone" value="${param.phone != null ? param.phone : ''}" required placeholder="请输入手机号码">
                </div>

                <div class="form-group">
                    <label for="address">详细地址<span class="required">*</span></label>
                    <input type="text" id="address" name="address" value="${param.address != null ? param.address : ''}" required placeholder="请输入详细地址（如：XX小区XX栋XX单元XX室）">
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="floor">楼层</label>
                        <input type="text" id="floor" name="floor" value="${param.floor != null ? param.floor : ''}" placeholder="请输入楼层（如：5楼）">
                    </div>

                    <div class="form-group">
                        <label for="preferredBrand">偏好品牌</label>
                        <input type="text" id="preferredBrand" name="preferredBrand" value="${param.preferredBrand != null ? param.preferredBrand : ''}" placeholder="请输入偏好品牌（如：农夫山泉）">
                    </div>
                </div>

                <!-- 订单类型选择 -->
                <div class="form-group">
                    <label>订单类型<span class="required">*</span></label>
                    <div class="order-type-selector">
                        <div class="order-type-option selected">
                            <div class="order-type-icon">🛒</div>
                            <div class="order-type-label">订购</div>
                        </div>
                        <div class="order-type-option">
                            <div class="order-type-icon">🔄</div>
                            <div class="order-type-label">退瓶</div>
                        </div>
                        <div class="order-type-option">
                            <div class="order-type-icon">🔁</div>
                            <div class="order-type-label">换瓶</div>
                        </div>
                    </div>
                </div>

                <!-- 订购数量 -->
                <div id="purchaseSection" class="form-group">
                    <label for="purchaseQuantity">订购数量（瓶）<span class="required">*</span></label>
                    <div class="quantity-input-group">
                        <button type="button" id="purchaseQuantityBtnMinus" class="quantity-btn">-</button>
                        <input type="number" id="purchaseQuantity" name="purchaseQuantity" min="0" value="0" class="quantity-input">
                        <button type="button" id="purchaseQuantityBtnPlus" class="quantity-btn">+</button>
                    </div>
                </div>

                <!-- 退瓶数量 -->
                <div id="returnSection" class="form-group">
                    <label for="returnQuantity">退瓶数量（个）<span class="required">*</span></label>
                    <div class="quantity-input-group">
                        <button type="button" id="returnQuantityBtnMinus" class="quantity-btn">-</button>
                        <input type="number" id="returnQuantity" name="returnQuantity" min="0" value="0" class="quantity-input">
                        <button type="button" id="returnQuantityBtnPlus" class="quantity-btn">+</button>
                    </div>
                </div>

                <!-- 换瓶数量 -->
                <div id="exchangeSection" class="form-group">
                    <label for="exchangeQuantity">换瓶数量（个）<span class="required">*</span></label>
                    <div class="quantity-input-group">
                        <button type="button" id="exchangeQuantityBtnMinus" class="quantity-btn">-</button>
                        <input type="number" id="exchangeQuantity" name="exchangeQuantity" min="0" value="0" class="quantity-input">
                        <button type="button" id="exchangeQuantityBtnPlus" class="quantity-btn">+</button>
                    </div>
                </div>

                <!-- 备注信息 -->
                <div class="form-group">
                    <label for="remark">备注信息</label>
                    <textarea id="remark" name="remark" placeholder="请输入备注信息（如：特殊配送要求、只放门口等）">${param.remark != null ? param.remark : ''}</textarea>
                </div>

                <!-- 价格信息 -->
                <div id="priceInfo" class="price-info">
                    <!-- 价格信息将通过JavaScript动态填充 -->
                </div>

                <!-- 隐藏字段 -->
                <input type="hidden" id="orderType" name="orderType" value="0">
                <input type="hidden" id="totalAmount" name="totalAmount" value="0.00">
                <input type="hidden" name="orderSource" value="1"> <!-- 自助下单 -->

                <!-- 提交按钮 -->
                <div class="form-actions">
                    <button type="submit" class="submit-btn">提交订单</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>