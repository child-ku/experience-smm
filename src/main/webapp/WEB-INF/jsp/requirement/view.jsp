<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看需求申报 - 企业培训管理系统</title>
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
        .status-badge {
            font-size: 0.8rem;
        }
        .priority-badge {
            font-size: 0.8rem;
        }
        .info-section {
            background-color: #f8f9fa;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 20px;
        }
        .info-section h6 {
            color: #0d6efd;
            margin-bottom: 15px;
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
                        <h5 class="mb-0"><i class="bi bi-eye"></i> 查看需求申报</h5>
                        <div>
                            <span class="badge ${requirement.priority == 'high' ? 'bg-danger' : requirement.priority == 'medium' ? 'bg-warning' : 'bg-info'} priority-badge">
                                <c:choose>
                                    <c:when test="${requirement.priority == 'high'}">高优先级</c:when>
                                    <c:when test="${requirement.priority == 'medium'}">中优先级</c:when>
                                    <c:when test="${requirement.priority == 'low'}">低优先级</c:when>
                                    <c:otherwise>未知</c:otherwise>
                                </c:choose>
                            </span>
                            <span class="badge ${requirement.status == 'pending' ? 'bg-warning' : requirement.status == 'approved' ? 'bg-success' : 'bg-danger'} status-badge ms-2">
                                <c:choose>
                                    <c:when test="${requirement.status == 'pending'}">待审批</c:when>
                                    <c:when test="${requirement.status == 'approved'}">已批准</c:when>
                                    <c:when test="${requirement.status == 'rejected'}">已拒绝</c:when>
                                    <c:otherwise>未知</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="row mb-4">
                            <div class="col-md-8">
                                <h3>${requirement.title}</h3>
                            </div>
                            <div class="col-md-4 text-end">
                                <p class="mb-1"><strong>需求编号：</strong> ${requirement.id}</p>
                                <p class="mb-0"><strong>提交时间：</strong> <fmt:formatDate value="${requirement.submitTime}" pattern="yyyy-MM-dd HH:mm:ss" /></p>
                            </div>
                        </div>
                        
                        <!-- 基本信息 -->
                        <div class="info-section">
                            <h6><i class="bi bi-info-circle"></i> 基本信息</h6>
                            <div class="row">
                                <div class="col-md-4">
                                    <p><strong>申请人：</strong> ${requirement.applicantName}</p>
                                    <p><strong>部门：</strong> ${requirement.department}</p>
                                </div>
                                <div class="col-md-4">
                                    <p><strong>期望完成时间：</strong> <fmt:formatDate value="${requirement.expectedDate}" pattern="yyyy-MM-dd" /></p>
                                    <p><strong>目标受众：</strong> ${requirement.targetAudience}</p>
                                </div>
                                <div class="col-md-4">
                                    <p><strong>预算：</strong> 
                                        <c:if test="${not empty requirement.budget}">
                                            ¥<fmt:formatNumber value="${requirement.budget}" pattern="#,##0.00" />
                                        </c:if>
                                        <c:if test="${empty requirement.budget}">
                                            未填写
                                        </c:if>
                                    </p>
                                    <p><strong>审批人：</strong> ${requirement.approverName}</p>
                                </div>
                            </div>
                        </div>
                        
                        <!-- 需求描述 -->
                        <div class="info-section">
                            <h6><i class="bi bi-file-text"></i> 需求描述</h6>
                            <p>${requirement.description}</p>
                        </div>
                        
                        <!-- 申请原因 -->
                        <c:if test="${not empty requirement.reason}">
                            <div class="info-section">
                                <h6><i class="bi bi-question-circle"></i> 申请原因</h6>
                                <p>${requirement.reason}</p>
                            </div>
                        </c:if>
                        
                        <!-- 预期成果 -->
                        <c:if test="${not empty requirement.expectedOutcome}">
                            <div class="info-section">
                                <h6><i class="bi bi-trophy"></i> 预期成果</h6>
                                <p>${requirement.expectedOutcome}</p>
                            </div>
                        </c:if>
                        
                        <!-- 审批信息 -->
                        <c:if test="${requirement.status != 'pending'}">
                            <div class="info-section">
                                <h6><i class="bi bi-clipboard-check"></i> 审批信息</h6>
                                <div class="row">
                                    <div class="col-md-6">
                                        <p><strong>审批状态：</strong> 
                                            <c:choose>
                                                <c:when test="${requirement.status == 'approved'}">
                                                    <span class="badge bg-success">已批准</span>
                                                </c:when>
                                                <c:when test="${requirement.status == 'rejected'}">
                                                    <span class="badge bg-danger">已拒绝</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-warning">待审批</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </p>
                                    </div>
                                    <div class="col-md-6">
                                        <p><strong>审批时间：</strong> <fmt:formatDate value="${requirement.approvalTime}" pattern="yyyy-MM-dd HH:mm:ss" /></p>
                                    </div>
                                </div>
                                <c:if test="${not empty requirement.approvalComments}">
                                    <p><strong>审批意见：</strong></p>
                                    <div class="border rounded p-3 bg-light">
                                        ${requirement.approvalComments}
                                    </div>
                                </c:if>
                            </div>
                        </c:if>
                        
                        <!-- 附件 -->
                        <c:if test="${not empty requirement.attachment}">
                            <div class="info-section">
                                <h6><i class="bi bi-paperclip"></i> 附件</h6>
                                <a href="#" class="btn btn-outline-primary btn-sm">
                                    <i class="bi bi-download"></i> 下载附件
                                </a>
                            </div>
                        </c:if>
                        
                        <hr>
                        
                        <div class="d-flex justify-content-between">
                            <a href="list" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> 返回列表</a>
                            <div>
                                <c:if test="${requirement.status == 'pending'}">
                                    <a href="edit?id=${requirement.id}" class="btn btn-warning"><i class="bi bi-pencil"></i> 编辑</a>
                                    <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                        <i class="bi bi-trash"></i> 删除
                                    </button>
                                </c:if>
                                <a href="#" class="btn btn-info"><i class="bi bi-printer"></i> 打印</a>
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
                    您确定要删除需求申报"${requirement.title}"吗？此操作不可恢复。
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <a href="delete?id=${requirement.id}" class="btn btn-danger">确认删除</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>