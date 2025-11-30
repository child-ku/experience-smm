<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看需求调研 - 企业培训管理系统</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar-brand {
            font-weight: bold;
        }
        .card {
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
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
        .question-item {
            border: 1px solid #e9ecef;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 15px;
            background-color: #f8f9fa;
        }
        .question-type {
            display: inline-block;
            background-color: #6c757d;
            color: white;
            padding: 3px 8px;
            border-radius: 3px;
            font-size: 0.8rem;
        }
        .status-badge {
            font-size: 0.8rem;
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="../../index.jsp">企业培训管理系统</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="../../index.jsp"><i class="bi bi-house-door"></i> 首页</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../user/list"><i class="bi bi-people"></i> 用户管理</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="list"><i class="bi bi-clipboard-data"></i> 需求调研</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../requirement/list"><i class="bi bi-list-check"></i> 需求申报</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../analysis/list"><i class="bi bi-graph-up"></i> 需求分析</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../approval/list"><i class="bi bi-check-circle"></i> 需求审批</a>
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
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-eye"></i> 查看需求调研</h5>
                    </div>
                    <div class="card-body">
                        <div class="row mb-4">
                            <div class="col-md-8">
                                <h4>${survey.title}</h4>
                                <p class="text-muted">${survey.description}</p>
                            </div>
                            <div class="col-md-4 text-end">
                                <span class="badge ${survey.status == 'active' ? 'bg-success' : 'bg-secondary'} status-badge">
                                    ${survey.status == 'active' ? '进行中' : '草稿'}
                                </span>
                            </div>
                        </div>
                        
                        <div class="row mb-4">
                            <div class="col-md-4">
                                <p><strong>创建者：</strong> ${survey.creatorName}</p>
                                <p><strong>创建时间：</strong> <fmt:formatDate value="${survey.createTime}" pattern="yyyy-MM-dd HH:mm:ss" /></p>
                            </div>
                            <div class="col-md-4">
                                <p><strong>开始时间：</strong> <fmt:formatDate value="${survey.startDate}" pattern="yyyy-MM-dd" /></p>
                                <p><strong>结束时间：</strong> <fmt:formatDate value="${survey.endDate}" pattern="yyyy-MM-dd" /></p>
                            </div>
                            <div class="col-md-4">
                                <p><strong>参与人数：</strong> ${survey.responseCount}</p>
                                <p><strong>问题数量：</strong> ${survey.questionCount}</p>
                            </div>
                        </div>
                        
                        <hr>
                        
                        <h5 class="mb-3">调研问题</h5>
                        <c:forEach items="${survey.questions}" var="question" varStatus="status">
                            <div class="question-item">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <h6>问题 ${status.index + 1}</h6>
                                    <span class="question-type">
                                        <c:choose>
                                            <c:when test="${question.type == 'text'}">文本输入</c:when>
                                            <c:when test="${question.type == 'single_choice'}">单选题</c:when>
                                            <c:when test="${question.type == 'multiple_choice'}">多选题</c:when>
                                            <c:when test="${question.type == 'rating'}">评分题</c:when>
                                            <c:otherwise>未知类型</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <p class="mb-2">${question.content}</p>
                                <c:if test="${question.required}">
                                    <span class="badge bg-danger">必填</span>
                                </c:if>
                                
                                <c:if test="${question.type == 'single_choice' or question.type == 'multiple_choice'}">
                                    <div class="mt-3">
                                        <strong>选项：</strong>
                                        <ul class="list-unstyled">
                                            <c:forEach items="${question.options}" var="option">
                                                <li><i class="bi bi-circle" style="font-size: 0.5rem;"></i> ${option}</li>
                                            </c:forEach>
                                        </ul>
                                    </div>
                                </c:if>
                                
                                <c:if test="${question.type == 'rating'}">
                                    <div class="mt-3">
                                        <strong>评分范围：</strong> ${question.minRating} - ${question.maxRating}
                                    </div>
                                </c:if>
                            </div>
                        </c:forEach>
                        
                        <hr>
                        
                        <div class="d-flex justify-content-between">
                            <a href="list" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> 返回列表</a>
                            <div>
                                <a href="edit?id=${survey.id}" class="btn btn-warning"><i class="bi bi-pencil"></i> 编辑</a>
                                <a href="responses?id=${survey.id}" class="btn btn-info"><i class="bi bi-bar-chart"></i> 查看回答</a>
                                <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                    <i class="bi bi-trash"></i> 删除
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 删除确认模态框 -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="deleteModalLabel">确认删除</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    您确定要删除需求调研"${survey.title}"吗？此操作不可恢复。
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <a href="delete?id=${survey.id}" class="btn btn-danger">确认删除</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>