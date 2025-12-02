<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>用户管理</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/user/add" class="btn btn-primary" ${sessionScope.hasPermission('user:add') ? '' : 'disabled'}>
                            <i class="icon-plus"></i> 添加用户
                        </a>
                        <button id="batchDeleteBtn" class="btn btn-danger" ${sessionScope.hasPermission('user:delete') ? '' : 'disabled'}>
                            <i class="icon-trash"></i> 批量删除
                        </button>
                    </div>
                </div>
                
                <div class="content-body">
                    <!-- 搜索筛选区域 -->
                    <div class="card search-card">
                        <div class="card-body">
                            <form id="searchForm" action="${pageContext.request.contextPath}/user/list" method="get" class="form-inline">
                                <div class="form-group mr-3">
                                    <label for="username" class="mr-2">用户名：</label>
                                    <input type="text" class="form-control" id="username" name="username" value="${searchParams.username}" placeholder="请输入用户名">
                                </div>
                                
                                <div class="form-group mr-3">
                                    <label for="realName" class="mr-2">真实姓名：</label>
                                    <input type="text" class="form-control" id="realName" name="realName" value="${searchParams.realName}" placeholder="请输入真实姓名">
                                </div>
                                
                                <div class="form-group mr-3">
                                    <label for="department" class="mr-2">部门：</label>
                                    <select class="form-control" id="department" name="department">
                                        <option value="">全部</option>
                                        <option value="技术部" ${searchParams.department == '技术部' ? 'selected' : ''}>技术部</option>
                                        <option value="采编部" ${searchParams.department == '采编部' ? 'selected' : ''}>采编部</option>
                                        <option value="管理部" ${searchParams.department == '管理部' ? 'selected' : ''}>管理部</option>
                                    </select>
                                </div>
                                
                                <div class="form-group mr-3">
                                    <label for="status" class="mr-2">状态：</label>
                                    <select class="form-control" id="status" name="status">
                                        <option value="">全部</option>
                                        <option value="ACTIVE" ${searchParams.status == 'ACTIVE' ? 'selected' : ''}>启用</option>
                                        <option value="INACTIVE" ${searchParams.status == 'INACTIVE' ? 'selected' : ''}>禁用</option>
                                    </select>
                                </div>
                                
                                <button type="submit" class="btn btn-primary mr-2">
                                    <i class="icon-search"></i> 搜索
                                </button>
                                
                                <button type="button" id="resetBtn" class="btn btn-secondary">
                                    <i class="icon-refresh"></i> 重置
                                </button>
                            </form>
                        </div>
                    </div>
                    
                    <!-- 数据表格 -->
                    <div class="card">
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>
                                                <input type="checkbox" id="selectAll">
                                            </th>
                                            <th>用户名</th>
                                            <th>真实姓名</th>
                                            <th>部门</th>
                                            <th>角色</th>
                                            <th>联系电话</th>
                                            <th>邮箱</th>
                                            <th>状态</th>
                                            <th>创建时间</th>
                                            <th>操作</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${pageInfo.list}" var="user">
                                            <tr>
                                                <td>
                                                    <input type="checkbox" class="userCheckbox" value="${user.id}">
                                                </td>
                                                <td>${user.username}</td>
                                                <td>${user.realName}</td>
                                                <td>${user.department}</td>
                                                <td>${user.role == 'ADMIN' ? '管理员' : user.role == 'OPERATOR' ? '操作员' : '查看员'}</td>
                                                <td>${user.phoneNumber}</td>
                                                <td>${user.email}</td>
                                                <td>
                                                    <span class="label status-${user.status.toLowerCase()}">
                                                        ${user.status == 'ACTIVE' ? '启用' : '禁用'}
                                                    </span>
                                                </td>
                                                <td>${user.createTime}</td>
                                                <td>
                                                    <div class="action-buttons">
                                                        <a href="${pageContext.request.contextPath}/user/detail/${user.id}" class="btn btn-info btn-sm">
                                                            <i class="icon-eye"></i> 查看
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/user/edit/${user.id}" class="btn btn-warning btn-sm" ${sessionScope.hasPermission('user:edit') ? '' : 'disabled'}>
                                                            <i class="icon-edit"></i> 编辑
                                                        </a>
                                                        <button class="btn btn-${user.status == 'ACTIVE' ? 'danger' : 'success'} btn-sm changeStatusBtn" 
                                                                data-id="${user.id}" 
                                                                data-status="${user.status}" 
                                                                ${sessionScope.hasPermission('user:edit') ? '' : 'disabled'}>
                                                            <i class="icon-refresh"></i> ${user.status == 'ACTIVE' ? '禁用' : '启用'}
                                                        </button>
                                                        <button class="btn btn-danger btn-sm deleteBtn" 
                                                                data-id="${user.id}" 
                                                                data-name="${user.realName}" 
                                                                ${sessionScope.hasPermission('user:delete') ? '' : 'disabled'}>
                                                            <i class="icon-trash"></i> 删除
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty pageInfo.list}">
                                            <tr>
                                                <td colspan="10" class="text-center">暂无数据</td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 分页控件 -->
                    <div class="pagination-wrapper">
                        <div class="pagination-info">
                            共 <strong>${pageInfo.total}</strong> 条记录，当前第 <strong>${pageInfo.pageNum}</strong> 页，共 <strong>${pageInfo.pages}</strong> 页
                        </div>
                        <div class="pagination-controls">
                            <ul class="pagination">
                                <li class="page-item ${pageInfo.isFirstPage ? 'disabled' : ''}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/user/list?pageNum=1&username=${searchParams.username}&realName=${searchParams.realName}&department=${searchParams.department}&status=${searchParams.status}">首页</a>
                                </li>
                                <li class="page-item ${pageInfo.hasPreviousPage ? '' : 'disabled'}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/user/list?pageNum=${pageInfo.pageNum-1}&username=${searchParams.username}&realName=${searchParams.realName}&department=${searchParams.department}&status=${searchParams.status}">上一页</a>
                                </li>
                                <c:forEach begin="${pageInfo.navigateFirstPage}" end="${pageInfo.navigateLastPage}" var="page">
                                    <li class="page-item ${pageInfo.pageNum == page ? 'active' : ''}">
                                        <a class="page-link" href="${pageContext.request.contextPath}/user/list?pageNum=${page}&username=${searchParams.username}&realName=${searchParams.realName}&department=${searchParams.department}&status=${searchParams.status}">${page}</a>
                                    </li>
                                </c:forEach>
                                <li class="page-item ${pageInfo.hasNextPage ? '' : 'disabled'}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/user/list?pageNum=${pageInfo.pageNum+1}&username=${searchParams.username}&realName=${searchParams.realName}&department=${searchParams.department}&status=${searchParams.status}">下一页</a>
                                </li>
                                <li class="page-item ${pageInfo.isLastPage ? 'disabled' : ''}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/user/list?pageNum=${pageInfo.pages}&username=${searchParams.username}&realName=${searchParams.realName}&department=${searchParams.department}&status=${searchParams.status}">末页</a>
                                </li>
                            </ul>
                            <div class="page-jump">
                                <span>跳至</span>
                                <input type="number" id="pageJumpInput" min="1" max="${pageInfo.pages}" value="${pageInfo.pageNum}">
                                <span>页</span>
                                <button id="pageJumpBtn" class="btn btn-sm btn-secondary">跳转</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- 确认对话框 -->
    <div class="modal" id="confirmModal" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="modalTitle">确认操作</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body" id="modalMessage">
                    您确定要执行此操作吗？
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">取消</button>
                    <button type="button" class="btn btn-primary" id="confirmActionBtn">确定</button>
                </div>
            </div>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/static/js/main.js"></script>
    <script>
        // 页面特定的脚本
        document.addEventListener('DOMContentLoaded', function() {
            // 高亮当前菜单项
            document.querySelector('.sidebar-menu li[data-menu="user"]').classList.add('active');
            
            // 全选/取消全选
            document.getElementById('selectAll').addEventListener('change', function() {
                const isChecked = this.checked;
                document.querySelectorAll('.userCheckbox').forEach(checkbox => {
                    checkbox.checked = isChecked;
                });
            });
            
            // 重置按钮
            document.getElementById('resetBtn').addEventListener('click', function() {
                document.getElementById('username').value = '';
                document.getElementById('realName').value = '';
                document.getElementById('department').value = '';
                document.getElementById('status').value = '';
            });
            
            // 分页跳转
            document.getElementById('pageJumpBtn').addEventListener('click', function() {
                const pageNum = document.getElementById('pageJumpInput').value;
                if (pageNum && pageNum >= 1 && pageNum <= ${pageInfo.pages}) {
                    window.location.href = '${pageContext.request.contextPath}/user/list?pageNum=' + pageNum + 
                        '&username=${searchParams.username}&realName=${searchParams.realName}&department=${searchParams.department}&status=${searchParams.status}';
                } else {
                    showMessage('请输入有效的页码', 'error');
                }
            });
            
            // 确认对话框相关
            let currentAction = null;
            let currentUserId = null;
            
            const confirmModal = document.getElementById('confirmModal');
            const modalTitle = document.getElementById('modalTitle');
            const modalMessage = document.getElementById('modalMessage');
            const confirmActionBtn = document.getElementById('confirmActionBtn');
            
            function showConfirmDialog(title, message, action, userId) {
                modalTitle.textContent = title;
                modalMessage.textContent = message;
                currentAction = action;
                currentUserId = userId;
                confirmModal.style.display = 'block';
            }
            
            function hideConfirmDialog() {
                confirmModal.style.display = 'none';
                currentAction = null;
                currentUserId = null;
            }
            
            // 关闭模态框
            document.querySelector('#confirmModal .close').addEventListener('click', hideConfirmDialog);
            
            // 点击模态框外部关闭
            window.addEventListener('click', function(event) {
                if (event.target === confirmModal) {
                    hideConfirmDialog();
                }
            });
            
            // 取消按钮
            document.querySelector('#confirmModal .btn-secondary').addEventListener('click', hideConfirmDialog);
            
            // 确认操作按钮
            confirmActionBtn.addEventListener('click', function() {
                if (currentAction === 'delete') {
                    window.location.href = '${pageContext.request.contextPath}/user/delete/' + currentUserId;
                } else if (currentAction === 'changeStatus') {
                    window.location.href = '${pageContext.request.contextPath}/user/changeStatus/' + currentUserId;
                }
                hideConfirmDialog();
            });
            
            // 删除按钮点击事件
            document.querySelectorAll('.deleteBtn').forEach(btn => {
                btn.addEventListener('click', function() {
                    const userId = this.getAttribute('data-id');
                    const userName = this.getAttribute('data-name');
                    showConfirmDialog('删除用户', '确定要删除用户「' + userName + '」吗？', 'delete', userId);
                });
            });
            
            // 状态更改按钮点击事件
            document.querySelectorAll('.changeStatusBtn').forEach(btn => {
                btn.addEventListener('click', function() {
                    const userId = this.getAttribute('data-id');
                    const status = this.getAttribute('data-status');
                    const actionText = status === 'ACTIVE' ? '禁用' : '启用';
                    showConfirmDialog(actionText + '用户', '确定要' + actionText + '此用户吗？', 'changeStatus', userId);
                });
            });
            
            // 批量删除按钮点击事件
            document.getElementById('batchDeleteBtn').addEventListener('click', function() {
                const selectedCheckboxes = document.querySelectorAll('.userCheckbox:checked');
                if (selectedCheckboxes.length === 0) {
                    showMessage('请至少选择一个用户', 'warning');
                    return;
                }
                
                const ids = Array.from(selectedCheckboxes).map(checkbox => checkbox.value);
                showConfirmDialog('批量删除', '确定要删除选中的 ' + selectedCheckboxes.length + ' 个用户吗？', 'batchDelete', ids.join(','));
            });
        });
    </script>
</body>
</html>