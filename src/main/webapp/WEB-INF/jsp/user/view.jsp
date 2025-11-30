<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看用户 - 企业培训管理系统</title>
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
        .user-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background-color: #e9ecef;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            color: #6c757d;
            margin: 0 auto;
        }
        .info-label {
            font-weight: bold;
            color: #495057;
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
                        <a class="nav-link active" href="list"><i class="bi bi-people"></i> 用户管理</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../survey/list"><i class="bi bi-clipboard-data"></i> 需求调研</a>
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
                        <h5 class="mb-0"><i class="bi bi-person"></i> 用户详情</h5>
                        <div>
                            <a href="edit/${user.id}" class="btn btn-light btn-sm"><i class="bi bi-pencil"></i> 编辑</a>
                            <a href="list" class="btn btn-light btn-sm"><i class="bi bi-arrow-left"></i> 返回列表</a>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4 text-center">
                                <div class="user-avatar">
                                    <i class="bi bi-person-fill"></i>
                                </div>
                                <h4 class="mt-3">${user.realName}</h4>
                                <p class="text-muted">${user.position}</p>
                                
                                <div class="mt-3">
                                    <c:choose>
                                        <c:when test="${user.status == 'active'}">
                                            <span class="badge bg-success fs-6">活跃</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary fs-6">未激活</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            
                            <div class="col-md-8">
                                <table class="table table-borderless">
                                    <tr>
                                        <td class="info-label" width="20%">用户ID：</td>
                                        <td>${user.id}</td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">用户名：</td>
                                        <td>${user.username}</td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">真实姓名：</td>
                                        <td>${user.realName}</td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">邮箱：</td>
                                        <td><a href="mailto:${user.email}">${user.email}</a></td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">电话：</td>
                                        <td>${user.phone}</td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">部门：</td>
                                        <td>${user.department}</td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">职位：</td>
                                        <td>${user.position}</td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">创建时间：</td>
                                        <td><fmt:formatDate value="${user.createdAt}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                                    </tr>
                                    <tr>
                                        <td class="info-label">更新时间：</td>
                                        <td><fmt:formatDate value="${user.updatedAt}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                                    </tr>
                                    <c:if test="${not empty user.remark}">
                                        <tr>
                                            <td class="info-label">备注：</td>
                                            <td>${user.remark}</td>
                                        </tr>
                                    </c:if>
                                </table>
                            </div>
                        </div>
                        
                        <div class="mt-4">
                            <h5>用户角色</h5>
                            <div class="row">
                                <div class="col-md-12">
                                    <c:choose>
                                        <c:when test="${empty userRoles}">
                                            <p class="text-muted">该用户尚未分配任何角色</p>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="table-responsive">
                                                <table class="table table-hover">
                                                    <thead>
                                                        <tr>
                                                            <th>角色名称</th>
                                                            <th>角色描述</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="userRole" items="${userRoles}">
                                                            <tr>
                                                                <td>${userRole.roleName}</td>
                                                                <td>${userRole.description}</td>
                                                            </tr>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>