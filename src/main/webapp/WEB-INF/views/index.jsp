<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>首页 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="/digital-archival/static/css/style.css">
</head>
<body>
    <div class="container">
        <!-- 顶部导航栏 -->
        <div class="header">
            <div class="logo">
                <h1>数字化古籍管理系统</h1>
            </div>
            <div class="user-info">
                <span>欢迎您，${user.realName}</span>
                <a href="/digital-archival/logout" class="logout-btn">退出登录</a>
            </div>
        </div>
        
        <!-- 主内容区 -->
        <div class="main-content">
            <!-- 左侧菜单 -->
            <div class="sidebar">
                <ul class="menu">
                    <li class="menu-item">
                        <a href="/digital-archival/index" class="menu-link active">
                            <span class="menu-icon">🏠</span>
                            <span class="menu-text">首页</span>
                        </a>
                    </li>
                    
                    <!-- 古籍档案管理 -->
                    <li class="menu-item">
                        <a href="/digital-archival/ancientBook/list" class="menu-link">
                            <span class="menu-icon">📚</span>
                            <span class="menu-text">古籍档案管理</span>
                        </a>
                    </li>
                    
                    <!-- 数字化采集管理 -->
                    <li class="menu-item">
                        <a href="/digital-archival/digitizationTask/list" class="menu-link">
                            <span class="menu-icon">📷</span>
                            <span class="menu-text">数字化采集任务</span>
                        </a>
                    </li>
                    
                    <!-- 设备管理 -->
                    <li class="menu-item">
                        <a href="/digital-archival/equipment/list" class="menu-link">
                            <span class="menu-icon">⚙️</span>
                            <span class="menu-text">采集设备管理</span>
                        </a>
                    </li>
                </ul>
            </div>
            
            <!-- 右侧内容 -->
            <div class="content">
                <div class="welcome-section">
                    <h2>欢迎使用数字化古籍管理系统</h2>
                    <p>本系统为ESMM-14数字化项目专用平台，提供古籍档案管理、数字化采集管理等功能。</p>
                    
                    <div class="stats-container">
                        <div class="stat-card">
                            <div class="stat-icon">📚</div>
                            <div class="stat-content">
                                <div class="stat-title">古籍总数</div>
                                <div class="stat-value" id="bookCount">0</div>
                            </div>
                        </div>
                        
                        <div class="stat-card">
                            <div class="stat-icon">📷</div>
                            <div class="stat-content">
                                <div class="stat-title">进行中任务</div>
                                <div class="stat-value" id="taskCount">0</div>
                            </div>
                        </div>
                        
                        <div class="stat-card">
                            <div class="stat-icon">⚙️</div>
                            <div class="stat-content">
                                <div class="stat-title">可用设备</div>
                                <div class="stat-value" id="equipmentCount">0</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="/digital-archival/static/js/jquery.min.js"></script>
    <script>
        $(document).ready(function() {
            // 模拟数据加载
            setTimeout(function() {
                $('#bookCount').text('128');
                $('#taskCount').text('15');
                $('#equipmentCount').text('8');
            }, 500);
        });
    </script>
</body>
</html>