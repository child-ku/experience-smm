<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>需求审批 - 企业培训管理系统</title>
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
        .table th {
            background-color: #f8f9fa;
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
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-check-circle"></i> 需求审批</h5>
                    </div>
                    <div class="card-body">
                        <!-- 搜索和筛选 -->
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <div class="input-group">
                                    <input type="text" class="form-control" placeholder="搜索需求标题或申请人..." id="searchInput">
                                    <button class="btn btn-outline-secondary" type="button" id="searchBtn">
                                        <i class="bi bi-search"></i>
                                    </button>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <select class="form-select" id="statusFilter">
                                    <option value="">所有状态</option>
                                    <option value="pending">待审批</option>
                                    <option value="approved">已批准</option>
                                    <option value="rejected">已拒绝</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <select class="form-select" id="priorityFilter">
                                    <option value="">所有优先级</option>
                                    <option value="high">高</option>
                                    <option value="medium">中</option>
                                    <option value="low">低</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <select class="form-select" id="departmentFilter">
                                    <option value="">所有部门</option>
                                    <option value="hr">人力资源部</option>
                                    <option value="finance">财务部</option>
                                    <option value="marketing">市场部</option>
                                    <option value="technology">技术部</option>
                                    <option value="operations">运营部</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <button class="btn btn-primary w-100" id="filterBtn">
                                    <i class="bi bi-funnel"></i> 筛选
                                </button>
                            </div>
                        </div>

                        <!-- 审批列表 -->
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>需求标题</th>
                                        <th>申请人</th>
                                        <th>部门</th>
                                        <th>优先级</th>
                                        <th>申请时间</th>
                                        <th>状态</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${requirements}" var="requirement">
                                        <tr>
                                            <td>${requirement.id}</td>
                                            <td>
                                                <a href="../requirement/view?id=${requirement.id}" class="text-decoration-none">
                                                    ${requirement.title}
                                                </a>
                                            </td>
                                            <td>${requirement.applicant}</td>
                                            <td>${requirement.department}</td>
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
                                            <td><fmt:formatDate value="${requirement.createTime}" pattern="yyyy-MM-dd" /></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${requirement.status == 'pending'}">
                                                        <span class="badge bg-warning">待审批</span>
                                                    </c:when>
                                                    <c:when test="${requirement.status == 'approved'}">
                                                        <span class="badge bg-success">已批准</span>
                                                    </c:when>
                                                    <c:when test="${requirement.status == 'rejected'}">
                                                        <span class="badge bg-danger">已拒绝</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">草稿</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <div class="btn-group" role="group">
                                                    <button type="button" class="btn btn-sm btn-info" 
                                                            onclick="viewRequirement(${requirement.id})">
                                                        <i class="bi bi-eye"></i> 查看
                                                    </button>
                                                    
                                                    <c:if test="${requirement.status == 'pending'}">
                                                        <button type="button" class="btn btn-sm btn-success" 
                                                                onclick="approveRequirement(${requirement.id})">
                                                            <i class="bi bi-check-circle"></i> 批准
                                                        </button>
                                                        <button type="button" class="btn btn-sm btn-danger" 
                                                                onclick="rejectRequirement(${requirement.id})">
                                                            <i class="bi bi-x-circle"></i> 拒绝
                                                        </button>
                                                    </c:if>
                                                    
                                                    <c:if test="${requirement.status == 'approved' || requirement.status == 'rejected'}">
                                                        <button type="button" class="btn btn-sm btn-warning" 
                                                                onclick="revertRequirement(${requirement.id})">
                                                            <i class="bi bi-arrow-clockwise"></i> 撤回
                                                        </button>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <!-- 分页 -->
                        <nav aria-label="Page navigation">
                            <ul class="pagination justify-content-center">
                                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                    <a class="page-link" href="list?page=${currentPage - 1}" aria-label="Previous">
                                        <span aria-hidden="true">&laquo;</span>
                                    </a>
                                </li>
                                
                                <c:forEach begin="1" end="${totalPages}" var="page">
                                    <li class="page-item ${currentPage == page ? 'active' : ''}">
                                        <a class="page-link" href="list?page=${page}">${page}</a>
                                    </li>
                                </c:forEach>
                                
                                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="list?page=${currentPage + 1}" aria-label="Next">
                                        <span aria-hidden="true">&raquo;</span>
                                    </a>
                                </li>
                            </ul>
                        </nav>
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
        let currentRequirementId = null;
        
        // 查看需求详情
        function viewRequirement(id) {
            window.open('../requirement/view?id=' + id, '_blank');
        }
        
        // 批准需求
        function approveRequirement(id) {
            currentRequirementId = id;
            document.getElementById('approveComment').value = '';
            new bootstrap.Modal(document.getElementById('approveModal')).show();
        }
        
        // 拒绝需求
        function rejectRequirement(id) {
            currentRequirementId = id;
            document.getElementById('rejectReason').value = '';
            new bootstrap.Modal(document.getElementById('rejectModal')).show();
        }
        
        // 撤回审批
        function revertRequirement(id) {
            if (confirm('您确定要撤回对此需求的审批吗？')) {
                window.location.href = 'revert?id=' + id;
            }
        }
        
        // 确认批准
        document.getElementById('confirmApprove').addEventListener('click', function() {
            const comment = document.getElementById('approveComment').value;
            window.location.href = 'approve?id=' + currentRequirementId + '&comment=' + encodeURIComponent(comment);
        });
        
        // 确认拒绝
        document.getElementById('confirmReject').addEventListener('click', function() {
            const reason = document.getElementById('rejectReason').value;
            if (!reason.trim()) {
                alert('请输入拒绝原因');
                return;
            }
            window.location.href = 'reject?id=' + currentRequirementId + '&reason=' + encodeURIComponent(reason);
        });
        
        // 搜索功能
        document.getElementById('searchBtn').addEventListener('click', function() {
            const keyword = document.getElementById('searchInput').value;
            window.location.href = 'list?keyword=' + encodeURIComponent(keyword);
        });
        
        // 筛选功能
        document.getElementById('filterBtn').addEventListener('click', function() {
            const status = document.getElementById('statusFilter').value;
            const priority = document.getElementById('priorityFilter').value;
            const department = document.getElementById('departmentFilter').value;
            
            let url = 'list?';
            if (status) url += 'status=' + status + '&';
            if (priority) url += 'priority=' + priority + '&';
            if (department) url += 'department=' + department + '&';
            
            // 移除最后一个&
            if (url.endsWith('&')) {
                url = url.substring(0, url.length - 1);
            }
            
            window.location.href = url;
        });
        
        // 回车键搜索
        document.getElementById('searchInput').addEventListener('keypress', function(event) {
            if (event.key === 'Enter') {
                document.getElementById('searchBtn').click();
            }
        });
    </script>
</body>
</html>