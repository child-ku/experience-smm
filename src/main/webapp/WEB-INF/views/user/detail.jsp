<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户详情 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>用户详情 - ${user.realName}</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                        <a href="${pageContext.request.contextPath}/user/edit/${user.id}" class="btn btn-warning" ${sessionScope.hasPermission('user:edit') ? '' : 'disabled'}>
                            <i class="icon-edit"></i> 编辑用户
                        </a>
                        <button class="btn btn-${user.status == 'ACTIVE' ? 'danger' : 'success'}" id="changeStatusBtn" ${sessionScope.hasPermission('user:edit') ? '' : 'disabled'}>
                            <i class="icon-refresh"></i> ${user.status == 'ACTIVE' ? '禁用' : '启用'}
                        </button>
                    </div>
                </div>
                
                <div class="content-body">
                    <!-- 基本信息卡片 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>基本信息</h2>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="info-item">
                                        <label>用户名：</label>
                                        <span>${user.username}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>真实姓名：</label>
                                        <span>${user.realName}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>部门：</label>
                                        <span>${user.department}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>角色：</label>
                                        <span class="label role-${user.role.toLowerCase()}">
                                            ${user.role == 'ADMIN' ? '管理员' : user.role == 'OPERATOR' ? '操作员' : '查看员'}
                                        </span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="info-item">
                                        <label>状态：</label>
                                        <span class="label status-${user.status.toLowerCase()}">
                                            ${user.status == 'ACTIVE' ? '启用' : '禁用'}
                                        </span>
                                    </div>
                                    <div class="info-item">
                                        <label>联系电话：</label>
                                        <span>${user.phoneNumber}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>邮箱：</label>
                                        <span>${user.email}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>最后登录时间：</label>
                                        <span>${user.lastLoginTime}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 详细信息 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>详细信息</h2>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="info-item">
                                        <label>性别：</label>
                                        <span>${user.gender == 'MALE' ? '男' : user.gender == 'FEMALE' ? '女' : '保密'}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>出生日期：</label>
                                        <span>${user.birthDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>入职日期：</label>
                                        <span>${user.entryDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>学历：</label>
                                        <span>${user.education}</span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="info-item">
                                        <label>职位：</label>
                                        <span>${user.position}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>工号：</label>
                                        <span>${user.employeeId}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>创建时间：</label>
                                        <span>${user.createTime}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>更新时间：</label>
                                        <span>${user.updateTime}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 权限信息 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>权限信息</h2>
                        </div>
                        <div class="card-body">
                            <div class="permissions-container">
                                <div class="permission-group">
                                    <h3>基础操作权限</h3>
                                    <div class="permission-list">
                                        <div class="permission-item">
                                            <span class="permission-name">用户管理：</span>
                                            <span class="permission-value">
                                                ${user.permissions.contains('user:view') ? '查看 ' : ''}
                                                ${user.permissions.contains('user:add') ? '添加 ' : ''}
                                                ${user.permissions.contains('user:edit') ? '编辑 ' : ''}
                                                ${user.permissions.contains('user:delete') ? '删除' : ''}
                                            </span>
                                        </div>
                                        <div class="permission-item">
                                            <span class="permission-name">古籍管理：</span>
                                            <span class="permission-value">
                                                ${user.permissions.contains('ancientBook:view') ? '查看 ' : ''}
                                                ${user.permissions.contains('ancientBook:add') ? '添加 ' : ''}
                                                ${user.permissions.contains('ancientBook:edit') ? '编辑 ' : ''}
                                                ${user.permissions.contains('ancientBook:delete') ? '删除' : ''}
                                            </span>
                                        </div>
                                        <div class="permission-item">
                                            <span class="permission-name">数字化任务：</span>
                                            <span class="permission-value">
                                                ${user.permissions.contains('digitizationTask:view') ? '查看 ' : ''}
                                                ${user.permissions.contains('digitizationTask:add') ? '添加 ' : ''}
                                                ${user.permissions.contains('digitizationTask:edit') ? '编辑 ' : ''}
                                                ${user.permissions.contains('digitizationTask:delete') ? '删除' : ''}
                                            </span>
                                        </div>
                                        <div class="permission-item">
                                            <span class="permission-name">设备管理：</span>
                                            <span class="permission-value">
                                                ${user.permissions.contains('collectionEquipment:view') ? '查看 ' : ''}
                                                ${user.permissions.contains('collectionEquipment:add') ? '添加 ' : ''}
                                                ${user.permissions.contains('collectionEquipment:edit') ? '编辑 ' : ''}
                                                ${user.permissions.contains('collectionEquipment:delete') ? '删除' : ''}
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 操作日志 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>最近操作日志</h2>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>操作时间</th>
                                            <th>操作类型</th>
                                            <th>操作内容</th>
                                            <th>IP地址</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${user.operationLogs}" var="log">
                                            <tr>
                                                <td>${log.operationTime}</td>
                                                <td>${log.operationType}</td>
                                                <td>${log.operationContent}</td>
                                                <td>${log.ipAddress}</td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty user.operationLogs}">
                                            <tr>
                                                <td colspan="4" class="text-center">暂无操作日志</td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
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
                    <h5 class="modal-title">确认操作</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    您确定要${user.status == 'ACTIVE' ? '禁用' : '启用'}用户「${user.realName}」吗？
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" id="cancelBtn">取消</button>
                    <button type="button" class="btn btn-primary" id="confirmBtn">确定</button>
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
            
            // 状态更改按钮点击事件
            const confirmModal = document.getElementById('confirmModal');
            const cancelBtn = document.getElementById('cancelBtn');
            const confirmBtn = document.getElementById('confirmBtn');
            
            document.getElementById('changeStatusBtn').addEventListener('click', function() {
                confirmModal.style.display = 'block';
            });
            
            cancelBtn.addEventListener('click', function() {
                confirmModal.style.display = 'none';
            });
            
            confirmBtn.addEventListener('click', function() {
                window.location.href = '${pageContext.request.contextPath}/user/changeStatus/${user.id}';
            });
            
            // 关闭模态框
            document.querySelector('#confirmModal .close').addEventListener('click', function() {
                confirmModal.style.display = 'none';
            });
            
            // 点击模态框外部关闭
            window.addEventListener('click', function(event) {
                if (event.target === confirmModal) {
                    confirmModal.style.display = 'none';
                }
            });
        });
    </script>
</body>
</html>