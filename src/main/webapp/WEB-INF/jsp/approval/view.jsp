<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>需求审批详情 - 企业培训管理系统</title>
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
        .priority-high {
            color: #dc3545;
            font-weight: bold;
        }
        .priority-medium {
            color: #ffc107;
            font-weight: bold;
        }
        .priority-low {
            color: #17a2b8;
            font-weight: bold;
        }
        .status-approved {
            color: #28a745;
            font-weight: bold;
        }
        .status-pending {
            color: #ffc107;
            font-weight: bold;
        }
        .status-rejected {
            color: #dc3545;
            font-weight: bold;
        }
        .timeline {
            position: relative;
            padding-left: 30px;
        }
        .timeline::before {
            content: '';
            position: absolute;
            left: 10px;
            top: 0;
            bottom: 0;
            width: 2px;
            background-color: #e9ecef;
        }
        .timeline-item {
            position: relative;
            margin-bottom: 20px;
        }
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -24px;
            top: 5px;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background-color: #0d6efd;
        }
        .timeline-item:last-child::before {
            background-color: #6c757d;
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
                        <a class="nav-link" href="../requirement/list"><i class="bi bi-list-check"></i> 需求申报</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../analysis/list"><i class="bi bi-graph-up"></i> 需求分析</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="list"><i class="bi bi-check-circle"></i> 需求审批</a>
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
            <div class="col-md-8">
                <!-- 需求详情 -->
                <div class="card mb-4">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0"><i class="bi bi-file-earmark-text"></i> 需求详情</h5>
                        <span class="badge bg-${requirement.status == 'approved' ? 'success' : (requirement.status == 'rejected' ? 'danger' : 'warning')}">
                            ${requirement.status == 'approved' ? '已批准' : (requirement.status == 'rejected' ? '已拒绝' : '待审批')}
                        </span>
                    </div>
                    <div class="card-body">
                        <table class="table table-borderless">
                            <tr>
                                <td width="20%"><strong>需求ID：</strong></td>
                                <td>${requirement.id}</td>
                            </tr>
                            <tr>
                                <td><strong>需求标题：</strong></td>
                                <td>${requirement.title}</td>
                            </tr>
                            <tr>
                                <td><strong>申请人：</strong></td>
                                <td>${requirement.applicant}</td>
                            </tr>
                            <tr>
                                <td><strong>部门：</strong></td>
                                <td>${requirement.department}</td>
                            </tr>
                            <tr>
                                <td><strong>优先级：</strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${requirement.priority == 'high'}">
                                            <span class="priority-high">高</span>
                                        </c:when>
                                        <c:when test="${requirement.priority == 'medium'}">
                                            <span class="priority-medium">中</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="priority-low">低</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                            <tr>
                                <td><strong>期望完成时间：</strong></td>
                                <td><fmt:formatDate value="${requirement.expectedDate}" pattern="yyyy-MM-dd" /></td>
                            </tr>
                            <tr>
                                <td><strong>申请时间：</strong></td>
                                <td><fmt:formatDate value="${requirement.createTime}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                            </tr>
                            <tr>
                                <td><strong>目标受众：</strong></td>
                                <td>${requirement.targetAudience}</td>
                            </tr>
                            <tr>
                                <td><strong>预算：</strong></td>
                                <td>￥${requirement.budget}</td>
                            </tr>
                            <tr>
                                <td><strong>需求描述：</strong></td>
                                <td>${requirement.description}</td>
                            </tr>
                            <tr>
                                <td><strong>申请原因：</strong></td>
                                <td>${requirement.reason}</td>
                            </tr>
                            <tr>
                                <td><strong>预期成果：</strong></td>
                                <td>${requirement.expectedOutcome}</td>
                            </tr>
                            <c:if test="${not empty requirement.attachment}">
                                <tr>
                                    <td><strong>附件：</strong></td>
                                    <td><a href="${requirement.attachment}" target="_blank">查看附件</a></td>
                                </tr>
                            </c:if>
                        </table>
                    </div>
                </div>

                <!-- 审批记录 -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-clock-history"></i> 审批记录</h5>
                    </div>
                    <div class="card-body">
                        <div class="timeline">
                            <div class="timeline-item">
                                <div class="d-flex justify-content-between">
                                    <h6>需求提交</h6>
                                    <small class="text-muted"><fmt:formatDate value="${requirement.createTime}" pattern="yyyy-MM-dd HH:mm" /></small>
                                </div>
                                <p class="mb-1">${requirement.applicant} 提交了需求申请</p>
                            </div>
                            
                            <c:if test="${not empty approvalHistory}">
                                <c:forEach items="${approvalHistory}" var="history">
                                    <div class="timeline-item">
                                        <div class="d-flex justify-content-between">
                                            <h6>${history.action == 'approved' ? '需求批准' : (history.action == 'rejected' ? '需求拒绝' : '需求撤回')}</h6>
                                            <small class="text-muted"><fmt:formatDate value="${history.createTime}" pattern="yyyy-MM-dd HH:mm" /></small>
                                        </div>
                                        <p class="mb-1">${history.approver} ${history.action == 'approved' ? '批准了' : (history.action == 'rejected' ? '拒绝了' : '撤回了')}需求</p>
                                        <c:if test="${not empty history.comment}">
                                            <p class="mb-1 text-muted">${history.comment}</p>
                                        </c:if>
                                    </div>
                                </c:forEach>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <!-- 审批操作 -->
                <c:if test="${requirement.status == 'pending'}">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="bi bi-gavel"></i> 审批操作</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-grid gap-2">
                                <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#approveModal">
                                    <i class="bi bi-check-circle"></i> 批准需求
                                </button>
                                <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#rejectModal">
                                    <i class="bi bi-x-circle"></i> 拒绝需求
                                </button>
                            </div>
                        </div>
                    </div>
                </c:if>

                <!-- 相关需求 -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-link-45deg"></i> 相关需求</h5>
                    </div>
                    <div class="card-body">
                        <ul class="list-group list-group-flush">
                            <c:forEach items="${relatedRequirements}" var="related">
                                <li class="list-group-item px-0">
                                    <a href="view?id=${related.id}" class="text-decoration-none">
                                        ${related.title}
                                    </a>
                                    <div class="small text-muted">
                                        ${related.department} - 
                                        <fmt:formatDate value="${related.createTime}" pattern="yyyy-MM-dd" />
                                    </div>
                                </li>
                            </c:forEach>
                        </ul>
                    </div>
                </div>

                <!-- 操作按钮 -->
                <div class="card">
                    <div class="card-body">
                        <div class="d-grid gap-2">
                            <a href="list" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> 返回列表
                            </a>
                            <a href="../requirement/view?id=${requirement.id}" class="btn btn-outline-primary">
                                <i class="bi bi-eye"></i> 查看原始需求
                            </a>
                            <button class="btn btn-outline-info" onclick="window.print()">
                                <i class="bi bi-printer"></i> 打印
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 批准模态框 -->
    <div class="modal fade" id="approveModal" tabindex="-1" aria-labelledby="approveModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="approveModalLabel">批准需求</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>您确定要批准此需求吗？</p>
                    <div class="mb-3">
                        <label for="approveComment" class="form-label">审批意见</label>
                        <textarea class="form-control" id="approveComment" rows="3" placeholder="请输入审批意见..."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="button" class="btn btn-success" id="confirmApprove">确认批准</button>
                </div>
            </div>
        </div>
    </div>

    <!-- 拒绝模态框 -->
    <div class="modal fade" id="rejectModal" tabindex="-1" aria-labelledby="rejectModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="rejectModalLabel">拒绝需求</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>您确定要拒绝此需求吗？</p>
                    <div class="mb-3">
                        <label for="rejectReason" class="form-label">拒绝原因</label>
                        <textarea class="form-control" id="rejectReason" rows="3" placeholder="请输入拒绝原因..." required></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="button" class="btn btn-danger" id="confirmReject">确认拒绝</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 确认批准
        document.getElementById('confirmApprove').addEventListener('click', function() {
            const comment = document.getElementById('approveComment').value;
            window.location.href = 'approve?id=${requirement.id}&comment=' + encodeURIComponent(comment);
        });
        
        // 确认拒绝
        document.getElementById('confirmReject').addEventListener('click', function() {
            const reason = document.getElementById('rejectReason').value;
            if (!reason.trim()) {
                alert('请输入拒绝原因');
                return;
            }
            window.location.href = 'reject?id=${requirement.id}&reason=' + encodeURIComponent(reason);
        });
    </script>
</body>
</html>