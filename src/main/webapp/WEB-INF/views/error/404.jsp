<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>页面未找到 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <style>
        body {
            background-color: #f5f7fa;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: 'Microsoft YaHei', sans-serif;
            text-align: center;
        }
        
        .error-container {
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
            padding: 40px;
            max-width: 500px;
            margin: 0 20px;
        }
        
        .error-code {
            font-size: 96px;
            font-weight: bold;
            color: #1890ff;
            margin: 0 0 20px 0;
        }
        
        .error-title {
            font-size: 24px;
            color: #333;
            margin: 0 0 16px 0;
        }
        
        .error-description {
            color: #666;
            margin: 0 0 30px 0;
            line-height: 1.6;
        }
        
        .error-actions {
            display: flex;
            flex-direction: column;
            gap: 12px;
            max-width: 200px;
            margin: 0 auto;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary {
            background-color: #1890ff;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #40a9ff;
        }
        
        .btn-secondary {
            background-color: #f0f0f0;
            color: #333;
        }
        
        .btn-secondary:hover {
            background-color: #e8e8e8;
        }
        
        .back-to-home {
            margin-top: 30px;
            color: #1890ff;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .back-to-home:hover {
            color: #40a9ff;
            text-decoration: underline;
        }
        
        .animate-fade-in {
            animation: fadeIn 0.5s ease-in;
        }
        
        .animate-slide-up {
            animation: slideUp 0.6s ease-out;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @media (max-width: 480px) {
            .error-code {
                font-size: 72px;
            }
            
            .error-title {
                font-size: 20px;
            }
            
            .error-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="error-container animate-fade-in">
        <div class="error-code animate-slide-up">404</div>
        <h1 class="error-title animate-slide-up">页面未找到</h1>
        <p class="error-description animate-slide-up">
            抱歉，您访问的页面不存在或已被删除。
            可能是以下原因：
        </p>
        <ul class="error-description animate-slide-up" style="text-align: left; margin: 0 0 30px 20px;">
            <li>URL输入错误</li>
            <li>页面已被移动或删除</li>
            <li>您没有权限访问此页面</li>
        </ul>
        <div class="error-actions animate-slide-up">
            <button class="btn btn-primary" onclick="window.history.back()">返回上一页</button>
            <a href="${pageContext.request.contextPath}/index" class="btn btn-secondary">返回首页</a>
        </div>
    </div>
    
    <script>
        // 添加动画延迟
        document.addEventListener('DOMContentLoaded', function() {
            const elements = document.querySelectorAll('.animate-slide-up');
            elements.forEach((element, index) => {
                element.style.animationDelay = `${index * 0.1}s`;
            });
            
            // 自动返回首页的倒计时
            let countdown = 15;
            const countdownElement = document.createElement('div');
            countdownElement.style.marginTop = '20px';
            countdownElement.style.color = '#999';
            countdownElement.style.fontSize = '14px';
            document.body.appendChild(countdownElement);
            
            const timer = setInterval(() => {
                countdown--;
                countdownElement.textContent = `将在 ${countdown} 秒后自动返回首页...`;
                
                if (countdown <= 0) {
                    clearInterval(timer);
                    window.location.href = '${pageContext.request.contextPath}/index';
                }
            }, 1000);
        });
    </script>
</body>
</html>