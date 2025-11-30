<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>需求调研列表 - 企业培训管理系统</title>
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
        .table th {
            background-color: #f8f9fa;
        }
        .pagination {
            justify-content: center;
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
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0"><i class="bi bi-clipboard-data"></i> 需求调研列表</h5>
                        <div>
                            <a href="add" class="btn btn-light btn-sm"><i class="bi bi-plus-circle"></i> 创建调研</a>
                        </div>
                    </div>
                    <div class="card-body">
                        <!-- 搜索表单 -->
                        <form method="get" action="search" class="mb-4">
                            <div class="row">
                                <div class="col-md-8">
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                                        <input type="text" class="form-control" name="keyword" placeholder="搜索调研标题或描述" value="${keyword}">
                                        <button class="btn btn-primary" type="submit">搜索</button>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <a href="list" class="btn btn-outline-secondary"><i class="bi bi-arrow-clockwise"></i> 重置</a>
                                    <a href="active" class="btn btn-outline-success"><i class="bi bi-check-circle"></i> 活跃调研</a>
                                </div>
                            </div>
                        </form>

                        <!-- 调研表格 -->
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>调研标题</th>
                                        <th>创建者</th>
                                        <th>开始时间</th>
                                        <th>结束时间</th>
                                        <th>状态</th>
                                        <th>创建时间</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="survey" items="${surveyPage.content}">
                                        <tr>
                                            <td>${survey.id}</td>
                                            <td>${survey.title}</td>
                                            <td>${survey.creatorName}</td>
                                            <td><fmt:formatDate value="${survey.startDate}" pattern="yyyy-MM-dd"/></td>
                                            <td><fmt:formatDate value="${survey.endDate}" pattern="yyyy-MM-dd"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${survey.status == 'active'}">
                                                        <span class="badge bg-success">进行中</span>
                                                    </c:when>
                                                    <c:when test="${survey.status == 'completed'}">
                                                        <span class="badge bg-secondary">已完成</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-warning">草稿</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td><fmt:formatDate value="${survey.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
                                            <td>
                                                <a href="view/${survey.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-eye"></i> 查看</a>
                                                <a href="edit/${survey.id}" class="btn btn-sm btn-outline-secondary"><i class="bi bi-pencil"></i> 编辑</a>
                                                <a href="delete/${survey.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('确定要删除此调研吗？')"><i class="bi bi-trash"></i> 删除</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <!-- 分页 -->
                        <nav aria-label="Page navigation">
                            <ul class="pagination">
                                <c:if test="${surveyPage.hasPrevious()}">
                                    <li class="page-item">
                                        <a class="page-link" href="?page=${surveyPage.number-1}&size=${surveyPage.size}&sort=${sort}&dir=${dir}" aria-label="Previous">
                                            <span aria-hidden="true">&laquo;</span>
                                        </a>
                                    </li>
                                </c:if>
                                
                                <c:forEach begin="0" end="${surveyPage.totalPages-1}" var="i">
                                    <c:choose>
                                        <c:when test="${i == surveyPage.number}">
                                            <li class="page-item active"><span class="page-link">${i+1}</span></li>
                                        </c:when>
                                        <c:otherwise>
                                            <li class="page-item">
                                                <a class="page-link" href="?page=${i}&size=${surveyPage.size}&sort=${sort}&dir=${dir}">${i+1}</a>
                                            </li>
                                        </c:otherwise>
                                    </c:choose>
                                </c:forEach>
                                
                                <c:if test="${surveyPage.hasNext()}">
                                    <li class="page-item">
                                        <a class="page-link" href="?page=${surveyPage.number+1}&size=${surveyPage.size}&sort=${sort}&dir=${dir}" aria-label="Next">
                                            <span aria-hidden="true">&raquo;</span>
                                        </a>
                                    </li>
                                </c:if>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>