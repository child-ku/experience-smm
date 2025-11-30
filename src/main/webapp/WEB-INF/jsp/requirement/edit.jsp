<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑需求申报 - 企业培训管理系统</title>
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
        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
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
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-pencil"></i> 编辑需求申报</h5>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                <i class="bi bi-exclamation-triangle"></i> ${error}
                            </div>
                        </c:if>
                        
                        <form action="edit" method="post">
                            <input type="hidden" name="id" value="${requirement.id}">
                            
                            <div class="row">
                                <div class="col-md-8">
                                    <div class="mb-3">
                                        <label for="title" class="form-label">需求标题 <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="title" name="title" value="${requirement.title}" required>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="mb-3">
                                        <label for="priority" class="form-label">优先级 <span class="text-danger">*</span></label>
                                        <select class="form-select" id="priority" name="priority" required>
                                            <option value="">请选择优先级</option>
                                            <option value="high" ${requirement.priority == 'high' ? 'selected' : ''}>高</option>
                                            <option value="medium" ${requirement.priority == 'medium' ? 'selected' : ''}>中</option>
                                            <option value="low" ${requirement.priority == 'low' ? 'selected' : ''}>低</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label for="department" class="form-label">部门 <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="department" name="department" value="${requirement.department}" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label for="expectedDate" class="form-label">期望完成时间</label>
                                        <input type="date" class="form-control" id="expectedDate" name="expectedDate" value="<fmt:formatDate value="${requirement.expectedDate}" pattern="yyyy-MM-dd" />">
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="description" class="form-label">需求描述 <span class="text-danger">*</span></label>
                                <textarea class="form-control" id="description" name="description" rows="5" required>${requirement.description}</textarea>
                            </div>
                            
                            <div class="mb-3">
                                <label for="reason" class="form-label">申请原因</label>
                                <textarea class="form-control" id="reason" name="reason" rows="3">${requirement.reason}</textarea>
                            </div>
                            
                            <div class="mb-3">
                                <label for="targetAudience" class="form-label">目标受众</label>
                                <input type="text" class="form-control" id="targetAudience" name="targetAudience" value="${requirement.targetAudience}" placeholder="例如：新员工、部门主管等">
                            </div>
                            
                            <div class="mb-3">
                                <label for="expectedOutcome" class="form-label">预期成果</label>
                                <textarea class="form-control" id="expectedOutcome" name="expectedOutcome" rows="3">${requirement.expectedOutcome}</textarea>
                            </div>
                            
                            <div class="mb-3">
                                <label for="budget" class="form-label">预算（元）</label>
                                <input type="number" class="form-control" id="budget" name="budget" min="0" step="0.01" value="${requirement.budget}">
                            </div>
                            
                            <div class="mb-3">
                                <label for="attachment" class="form-label">附件</label>
                                <input type="file" class="form-control" id="attachment" name="attachment">
                                <div class="form-text">支持上传相关文档，如需求说明、参考材料等</div>
                                <c:if test="${not empty requirement.attachment}">
                                    <div class="mt-2">
                                        <small class="text-muted">当前附件：${requirement.attachment}</small>
                                    </div>
                                </c:if>
                            </div>
                            
                            <div class="d-flex justify-content-between">
                                <a href="list" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> 返回列表</a>
                                <button type="submit" class="btn btn-primary"><i class="bi bi-check-circle"></i> 保存修改</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // 设置期望完成时间的最小值为今天
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('expectedDate').setAttribute('min', today);
        });
    </script>
</body>
</html>