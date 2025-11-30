<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>需求申报列表 - 企业培训管理系统</title>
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
        .status-badge {
            font-size: 0.8rem;
        }
        .priority-badge {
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
                        <a class="nav-link" href="../survey/list"><i class="bi bi-clipboard-data"></i> 需求调研</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="list"><i class="bi bi-list-check"></i> 需求申报</a>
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
                        <h5 class="mb-0"><i class="bi bi-list-check"></i> 需求申报列表</h5>
                        <a href="add" class="btn btn-light"><i class="bi bi-plus-circle"></i> 新建申报</a>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty message}">
                            <div class="alert alert-success" role="alert">
                                <i class="bi bi-check-circle"></i> ${message}
                            </div>
                        </c:if>
                        
                        <!-- 搜索和筛选 -->
                        <div class="row mb-3">
                            <div class="col-md-8">
                                <form action="list" method="get" class="d-flex">
                                    <input class="form-control me-2" type="search" name="keyword" placeholder="搜索需求标题、描述..." value="${keyword}">
                                    <button class="btn btn-outline-primary" type="submit"><i class="bi bi-search"></i> 搜索</button>
                                </form>
                            </div>
                            <div class="col-md-4">
                                <div class="d-flex">
                                    <a href="list?status=pending" class="btn ${status == 'pending' ? 'btn-primary' : 'btn-outline-primary'} me-2">待处理</a>
                                    <a href="list" class="btn ${status == null ? 'btn-primary' : 'btn-outline-primary'}">全部</a>
                                </div>
                            </div>
                        </div>
                        
                        <!-- 需求列表表格 -->
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>需求标题</th>
                                        <th>申请人</th>
                                        <th>部门</th>
                                        <th>优先级</th>
                                        <th>状态</th>
                                        <th>提交时间</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${requirements}" var="requirement">
                                        <tr>
                                            <td>${requirement.id}</td>
                                            <td>${requirement.title}</td>
                                            <td>${requirement.applicantName}</td>
                                            <td>${requirement.department}</td>
                                            <td>
                                                <span class="badge ${requirement.priority == 'high' ? 'bg-danger' : requirement.priority == 'medium' ? 'bg-warning' : 'bg-info'} priority-badge">
                                                    <c:choose>
                                                        <c:when test="${requirement.priority == 'high'}">高</c:when>
                                                        <c:when test="${requirement.priority == 'medium'}">中</c:when>
                                                        <c:when test="${requirement.priority == 'low'}">低</c:when>
                                                        <c:otherwise>未知</c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </td>
                                            <td>
                                                <span class="badge ${requirement.status == 'pending' ? 'bg-warning' : requirement.status == 'approved' ? 'bg-success' : 'bg-danger'} status-badge">
                                                    <c:choose>
                                                        <c:when test="${requirement.status == 'pending'}">待审批</c:when>
                                                        <c:when test="${requirement.status == 'approved'}">已批准</c:when>
                                                        <c:when test="${requirement.status == 'rejected'}">已拒绝</c:when>
                                                        <c:otherwise>未知</c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </td>
                                            <td><fmt:formatDate value="${requirement.submitTime}" pattern="yyyy-MM-dd" /></td>
                                            <td>
                                                <div class="btn-group" role="group">
                                                    <a href="view?id=${requirement.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-eye"></i></a>
                                                    <c:if test="${requirement.status == 'pending'}">
                                                        <a href="edit?id=${requirement.id}" class="btn btn-sm btn-outline-warning"><i class="bi bi-pencil"></i></a>
                                                        <button type="button" class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#deleteModal" data-id="${requirement.id}" data-title="${requirement.title}">
                                                            <i class="bi bi-trash"></i>
                                                        </button>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                        
                        <!-- 分页控件 -->
                        <nav aria-label="需求列表分页">
                            <ul class="pagination justify-content-center">
                                <c:if test="${currentPage > 1}">
                                    <li class="page-item">
                                        <a class="page-link" href="list?page=${currentPage - 1}&keyword=${keyword}&status=${status}">上一页</a>
                                    </li>
                                </c:if>
                                
                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                                        <a class="page-link" href="list?page=${i}&keyword=${keyword}&status=${status}">${i}</a>
                                    </li>
                                </c:forEach>
                                
                                <c:if test="${currentPage < totalPages}">
                                    <li class="page-item">
                                        <a class="page-link" href="list?page=${currentPage + 1}&keyword=${keyword}&status=${status}">下一页</a>
                                    </li>
                                </c:if>
                            </ul>
                        </nav>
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
                    您确定要删除需求"<span id="deleteTitle"></span>"吗？此操作不可恢复。
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <a href="#" id="confirmDelete" class="btn btn-danger">确认删除</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // 删除确认模态框
            const deleteModal = document.getElementById('deleteModal');
            deleteModal.addEventListener('show.bs.modal', function(event) {
                const button = event.relatedTarget;
                const id = button.getAttribute('data-id');
                const title = button.getAttribute('data-title');
                
                document.getElementById('deleteTitle').textContent = title;
                document.getElementById('confirmDelete').setAttribute('href', 'delete?id=' + id);
            });
        });
    </script>
</body>
</html>