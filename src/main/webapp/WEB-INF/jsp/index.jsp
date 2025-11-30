<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>企业培训管理系统</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar-brand {
            font-weight: bold;
        }
        .card {
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            margin-bottom: 20px;
            transition: transform 0.3s;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card-header {
            background-color: #0d6efd;
            color: white;
            border-radius: 10px 10px 0 0 !important;
        }
        .btn-primary {
            background-color: #0d6efd;
            border-color: #0d6efd;
        }
        .footer {
            margin-top: 50px;
            padding: 20px 0;
            background-color: #343a40;
            color: white;
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">企业培训管理系统</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="#"><i class="bi bi-house-door"></i> 首页</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="user/list"><i class="bi bi-people"></i> 用户管理</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="survey/list"><i class="bi bi-clipboard-data"></i> 需求调研</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="requirement/list"><i class="bi bi-list-check"></i> 需求申报</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="analysis/list"><i class="bi bi-graph-up"></i> 需求分析</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="approval/list"><i class="bi bi-check-circle"></i> 需求审批</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> 当前用户
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#"><i class="bi bi-person"></i> 个人信息</a></li>
                            <li><a class="dropdown-item" href="#"><i class="bi bi-gear"></i> 系统设置</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#"><i class="bi bi-box-arrow-right"></i> 退出登录</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 主要内容 -->
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <div class="jumbotron bg-white p-5 rounded">
                    <h1 class="display-4">欢迎使用企业培训管理系统</h1>
                    <p class="lead">这是一个集需求调研、需求申报、需求分析和需求审批于一体的企业培训管理平台。</p>
                    <hr class="my-4">
                    <p>您可以通过上方的导航栏访问各个功能模块，开始使用系统。</p>
                </div>
            </div>
        </div>

        <!-- 功能卡片 -->
        <div class="row mt-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0"><i class="bi bi-people"></i> 用户管理</h5>
                    </div>
                    <div class="card-body">
                        <p class="card-text">管理系统中的用户信息，包括添加、编辑、删除用户等操作。</p>
                        <a href="user/list" class="btn btn-primary">进入管理</a>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0"><i class="bi bi-clipboard-data"></i> 需求调研</h5>
                    </div>
                    <div class="card-body">
                        <p class="card-text">创建和管理培训需求调研问卷，收集员工培训需求。</p>
                        <a href="survey/list" class="btn btn-primary">进入管理</a>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0"><i class="bi bi-list-check"></i> 需求申报</h5>
                    </div>
                    <div class="card-body">
                        <p class="card-text">员工可以在此提交个人培训需求，等待审批。</p>
                        <a href="requirement/list" class="btn btn-primary">进入管理</a>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0"><i class="bi bi-graph-up"></i> 需求分析</h5>
                    </div>
                    <div class="card-body">
                        <p class="card-text">对收集到的培训需求进行统计分析，生成报告。</p>
                        <a href="analysis/list" class="btn btn-primary">进入管理</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- 统计数据 -->
        <div class="row mt-5">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0"><i class="bi bi-bar-chart"></i> 系统统计</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-3">
                                <div class="text-center">
                                    <h2 class="text-primary">150</h2>
                                    <p>注册用户</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="text-center">
                                    <h2 class="text-success">25</h2>
                                    <p>活跃调研</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="text-center">
                                    <h2 class="text-warning">42</h2>
                                    <p>待处理需求</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="text-center">
                                    <h2 class="text-info">18</h2>
                                    <p>分析报告</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 页脚 -->
    <footer class="footer">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <h5>企业培训管理系统</h5>
                    <p>提供全方位的企业培训需求管理解决方案</p>
                </div>
                <div class="col-md-6 text-end">
                    <p>&copy; 2023 企业培训管理系统. 保留所有权利.</p>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>