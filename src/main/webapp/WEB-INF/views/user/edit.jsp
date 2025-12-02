<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑用户 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>编辑用户 - ${user.realName}</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                        <a href="${pageContext.request.contextPath}/user/detail/${user.id}" class="btn btn-info">
                            <i class="icon-eye"></i> 查看详情
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-header">
                            <h2>用户信息编辑</h2>
                        </div>
                        <div class="card-body">
                            <form id="editForm" action="${pageContext.request.contextPath}/user/update" method="post" class="form-horizontal">
                                <input type="hidden" name="id" value="${user.id}">
                                
                                <div class="form-section">
                                    <h3>基本信息</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="username" class="required">用户名</label>
                                            <input type="text" class="form-control" id="username" name="username" value="${user.username}" required readonly>
                                            <small class="form-text text-muted">用户名不可修改</small>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="realName" class="required">真实姓名</label>
                                            <input type="text" class="form-control" id="realName" name="realName" value="${user.realName}" required>
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="department" class="required">部门</label>
                                            <select class="form-control" id="department" name="department" required>
                                                <option value="">请选择部门</option>
                                                <option value="技术部" ${user.department == '技术部' ? 'selected' : ''}>技术部</option>
                                                <option value="采编部" ${user.department == '采编部' ? 'selected' : ''}>采编部</option>
                                                <option value="管理部" ${user.department == '管理部' ? 'selected' : ''}>管理部</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="role" class="required">角色</label>
                                            <select class="form-control" id="role" name="role" required>
                                                <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>管理员</option>
                                                <option value="OPERATOR" ${user.role == 'OPERATOR' ? 'selected' : ''}>操作员</option>
                                                <option value="VIEWER" ${user.role == 'VIEWER' ? 'selected' : ''}>查看员</option>
                                            </select>
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="status" class="required">状态</label>
                                            <select class="form-control" id="status" name="status" required>
                                                <option value="ACTIVE" ${user.status == 'ACTIVE' ? 'selected' : ''}>启用</option>
                                                <option value="INACTIVE" ${user.status == 'INACTIVE' ? 'selected' : ''}>禁用</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="phoneNumber">联系电话</label>
                                            <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" value="${user.phoneNumber}" placeholder="请输入联系电话">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="email">邮箱</label>
                                            <input type="email" class="form-control" id="email" name="email" value="${user.email}" placeholder="请输入邮箱地址">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="gender">性别</label>
                                            <select class="form-control" id="gender" name="gender">
                                                <option value="">请选择性别</option>
                                                <option value="MALE" ${user.gender == 'MALE' ? 'selected' : ''}>男</option>
                                                <option value="FEMALE" ${user.gender == 'FEMALE' ? 'selected' : ''}>女</option>
                                                <option value="OTHER" ${user.gender == 'OTHER' ? 'selected' : ''}>保密</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>详细信息</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="birthDate">出生日期</label>
                                            <input type="date" class="form-control" id="birthDate" name="birthDate" value="${user.birthDate}">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="entryDate">入职日期</label>
                                            <input type="date" class="form-control" id="entryDate" name="entryDate" value="${user.entryDate}">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="education">学历</label>
                                            <input type="text" class="form-control" id="education" name="education" value="${user.education}" placeholder="请输入学历">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="position">职位</label>
                                            <input type="text" class="form-control" id="position" name="position" value="${user.position}" placeholder="请输入职位">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="employeeId">工号</label>
                                            <input type="text" class="form-control" id="employeeId" name="employeeId" value="${user.employeeId}" placeholder="请输入工号">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>密码设置 <small class="text-muted">(不修改请留空)</small></h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="password">新密码</label>
                                            <input type="password" class="form-control" id="password" name="password" placeholder="请输入新密码">
                                            <small class="form-text text-muted">密码长度至少8位，包含字母和数字</small>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="confirmPassword">确认密码</label>
                                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="请再次输入新密码">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>权限设置</h3>
                                    
                                    <div class="permission-section">
                                        <div class="permission-group">
                                            <h4>用户管理权限</h4>
                                            <div class="permission-options">
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="user:view" ${user.permissions.contains('user:view') ? 'checked' : ''}> 查看用户
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="user:add" ${user.permissions.contains('user:add') ? 'checked' : ''}> 添加用户
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="user:edit" ${user.permissions.contains('user:edit') ? 'checked' : ''}> 编辑用户
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="user:delete" ${user.permissions.contains('user:delete') ? 'checked' : ''}> 删除用户
                                                </label>
                                            </div>
                                        </div>
                                        
                                        <div class="permission-group">
                                            <h4>古籍管理权限</h4>
                                            <div class="permission-options">
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="ancientBook:view" ${user.permissions.contains('ancientBook:view') ? 'checked' : ''}> 查看古籍
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="ancientBook:add" ${user.permissions.contains('ancientBook:add') ? 'checked' : ''}> 添加古籍
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="ancientBook:edit" ${user.permissions.contains('ancientBook:edit') ? 'checked' : ''}> 编辑古籍
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="ancientBook:delete" ${user.permissions.contains('ancientBook:delete') ? 'checked' : ''}> 删除古籍
                                                </label>
                                            </div>
                                        </div>
                                        
                                        <div class="permission-group">
                                            <h4>数字化任务权限</h4>
                                            <div class="permission-options">
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="digitizationTask:view" ${user.permissions.contains('digitizationTask:view') ? 'checked' : ''}> 查看任务
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="digitizationTask:add" ${user.permissions.contains('digitizationTask:add') ? 'checked' : ''}> 添加任务
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="digitizationTask:edit" ${user.permissions.contains('digitizationTask:edit') ? 'checked' : ''}> 编辑任务
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="digitizationTask:delete" ${user.permissions.contains('digitizationTask:delete') ? 'checked' : ''}> 删除任务
                                                </label>
                                            </div>
                                        </div>
                                        
                                        <div class="permission-group">
                                            <h4>设备管理权限</h4>
                                            <div class="permission-options">
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="collectionEquipment:view" ${user.permissions.contains('collectionEquipment:view') ? 'checked' : ''}> 查看设备
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="collectionEquipment:add" ${user.permissions.contains('collectionEquipment:add') ? 'checked' : ''}> 添加设备
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="collectionEquipment:edit" ${user.permissions.contains('collectionEquipment:edit') ? 'checked' : ''}> 编辑设备
                                                </label>
                                                <label class="checkbox-inline">
                                                    <input type="checkbox" name="permissions" value="collectionEquipment:delete" ${user.permissions.contains('collectionEquipment:delete') ? 'checked' : ''}> 删除设备
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-actions">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="icon-save"></i> 保存更改
                                    </button>
                                    <button type="reset" class="btn btn-secondary">
                                        <i class="icon-refresh"></i> 重置
                                    </button>
                                    <a href="${pageContext.request.contextPath}/user/list" class="btn btn-danger">
                                        <i class="icon-cancel"></i> 取消
                                    </a>
                                </div>
                            </form>
                        </div>
                    </div>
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
            
            // 表单验证和提交
            const editForm = document.getElementById('editForm');
            
            editForm.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // 执行表单验证
                let isValid = true;
                const requiredFields = this.querySelectorAll('[required]');
                
                requiredFields.forEach(field => {
                    if (!field.value.trim()) {
                        isValid = false;
                        field.classList.add('is-invalid');
                        
                        // 添加错误提示
                        let errorElement = field.nextElementSibling;
                        if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                            errorElement = document.createElement('div');
                            errorElement.className = 'invalid-feedback';
                            errorElement.textContent = '此字段为必填项';
                            field.parentNode.appendChild(errorElement);
                        }
                    } else {
                        field.classList.remove('is-invalid');
                        const errorElement = field.nextElementSibling;
                        if (errorElement && errorElement.classList.contains('invalid-feedback')) {
                            errorElement.remove();
                        }
                    }
                });
                
                // 邮箱格式验证
                const emailField = document.getElementById('email');
                if (emailField.value.trim()) {
                    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailPattern.test(emailField.value.trim())) {
                        isValid = false;
                        emailField.classList.add('is-invalid');
                        
                        let errorElement = emailField.nextElementSibling;
                        if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                            errorElement = document.createElement('div');
                            errorElement.className = 'invalid-feedback';
                            errorElement.textContent = '请输入有效的邮箱地址';
                            emailField.parentNode.appendChild(errorElement);
                        }
                    }
                }
                
                // 电话格式验证
                const phoneField = document.getElementById('phoneNumber');
                if (phoneField.value.trim()) {
                    const phonePattern = /^1[3-9]\d{9}$/;
                    if (!phonePattern.test(phoneField.value.trim())) {
                        isValid = false;
                        phoneField.classList.add('is-invalid');
                        
                        let errorElement = phoneField.nextElementSibling;
                        if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                            errorElement = document.createElement('div');
                            errorElement.className = 'invalid-feedback';
                            errorElement.textContent = '请输入有效的手机号码';
                            phoneField.parentNode.appendChild(errorElement);
                        }
                    }
                }
                
                // 密码验证
                const passwordField = document.getElementById('password');
                const confirmPasswordField = document.getElementById('confirmPassword');
                
                if (passwordField.value.trim()) {
                    const passwordPattern = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{8,}$/;
                    
                    if (!passwordPattern.test(passwordField.value)) {
                        isValid = false;
                        passwordField.classList.add('is-invalid');
                        
                        let errorElement = passwordField.nextElementSibling;
                        if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                            errorElement = document.createElement('div');
                            errorElement.className = 'invalid-feedback';
                            errorElement.textContent = '密码至少8位，必须包含字母和数字';
                            passwordField.parentNode.appendChild(errorElement);
                        }
                    }
                    
                    if (passwordField.value !== confirmPasswordField.value) {
                        isValid = false;
                        confirmPasswordField.classList.add('is-invalid');
                        
                        let errorElement = confirmPasswordField.nextElementSibling;
                        if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                            errorElement = document.createElement('div');
                            errorElement.className = 'invalid-feedback';
                            errorElement.textContent = '两次输入的密码不一致';
                            confirmPasswordField.parentNode.appendChild(errorElement);
                        }
                    }
                } else if (confirmPasswordField.value.trim()) {
                    isValid = false;
                    confirmPasswordField.classList.add('is-invalid');
                    
                    let errorElement = confirmPasswordField.nextElementSibling;
                    if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                        errorElement = document.createElement('div');
                        errorElement.className = 'invalid-feedback';
                        errorElement.textContent = '请先输入新密码';
                        confirmPasswordField.parentNode.appendChild(errorElement);
                    }
                }
                
                if (isValid) {
                    // 显示保存确认对话框
                    if (confirm('确定要保存更改吗？')) {
                        this.submit();
                    }
                } else {
                    showMessage('请填写所有必填字段并检查格式是否正确', 'error');
                }
            });
            
            // 为必填字段添加模糊验证
            document.querySelectorAll('[required]').forEach(field => {
                field.addEventListener('blur', function() {
                    if (this.value.trim()) {
                        this.classList.remove('is-invalid');
                        const errorElement = this.nextElementSibling;
                        if (errorElement && errorElement.classList.contains('invalid-feedback')) {
                            errorElement.remove();
                        }
                    }
                });
            });
            
            // 邮箱字段验证
            document.getElementById('email').addEventListener('blur', function() {
                if (this.value.trim()) {
                    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailPattern.test(this.value.trim())) {
                        this.classList.add('is-invalid');
                        
                        let errorElement = this.nextElementSibling;
                        if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                            errorElement = document.createElement('div');
                            errorElement.className = 'invalid-feedback';
                            errorElement.textContent = '请输入有效的邮箱地址';
                            this.parentNode.appendChild(errorElement);
                        }
                    } else {
                        this.classList.remove('is-invalid');
                        const errorElement = this.nextElementSibling;
                        if (errorElement && errorElement.classList.contains('invalid-feedback')) {
                            errorElement.remove();
                        }
                    }
                }
            });
            
            // 角色选择与权限联动
            document.getElementById('role').addEventListener('change', function() {
                const role = this.value;
                const checkboxes = document.querySelectorAll('input[name="permissions"]');
                
                checkboxes.forEach(checkbox => {
                    if (role === 'ADMIN') {
                        checkbox.checked = true;
                        checkbox.disabled = false;
                    } else if (role === 'OPERATOR') {
                        checkbox.checked = checkbox.value.includes(':view') || checkbox.value.includes(':add') || checkbox.value.includes(':edit');
                        checkbox.disabled = false;
                    } else if (role === 'VIEWER') {
                        checkbox.checked = checkbox.value.includes(':view');
                        checkbox.disabled = true;
                    }
                });
            });
        });
    </script>
</body>
</html>