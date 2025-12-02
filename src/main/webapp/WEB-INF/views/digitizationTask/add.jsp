<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加任务 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>添加数字化任务</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/digitizationTask/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/digitizationTask/save" method="post" id="addTaskForm">
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="taskName">任务名称 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="taskName" name="taskName" required placeholder="请输入任务名称">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="ancientBookId">关联古籍 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="ancientBookId" name="ancientBookId" required>
                                                <option value="">请选择古籍</option>
                                                <c:forEach items="${ancientBookList}" var="book">
                                                    <option value="${book.id}">${book.bookName} - ${book.collectionCode}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="responsiblePerson">负责人 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="responsiblePerson" name="responsiblePerson" required placeholder="请输入负责人姓名">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="priority">优先级 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="priority" name="priority" required>
                                                <option value="HIGH">高</option>
                                                <option value="MEDIUM">中</option>
                                                <option value="LOW">低</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="status">状态</label>
                                            <select class="form-control" id="status" name="status">
                                                <option value="PENDING">待开始</option>
                                                <option value="IN_PROGRESS">进行中</option>
                                                <option value="PAUSED">已暂停</option>
                                            </select>
                                        </div>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="planStartDate">计划开始日期</label>
                                            <input type="date" class="form-control" id="planStartDate" name="planStartDate">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="planCompletionDate">计划完成日期</label>
                                            <input type="date" class="form-control" id="planCompletionDate" name="planCompletionDate">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="totalPages">总页数</label>
                                            <input type="number" class="form-control" id="totalPages" name="totalPages" min="1" placeholder="请输入古籍总页数">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="completedPages">已完成页数</label>
                                            <input type="number" class="form-control" id="completedPages" name="completedPages" min="0" value="0" placeholder="请输入已完成页数">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="progress">进度 (%)</label>
                                            <input type="number" class="form-control" id="progress" name="progress" min="0" max="100" value="0" placeholder="请输入任务进度">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-group">
                                    <label for="description">任务描述</label>
                                    <textarea class="form-control" id="description" name="description" rows="4" placeholder="请输入任务描述"></textarea>
                                </div>
                                
                                <div class="form-group">
                                    <label for="remarks">备注</label>
                                    <textarea class="form-control" id="remarks" name="remarks" rows="3" placeholder="请输入备注信息"></textarea>
                                </div>
                                
                                <div class="form-actions">
                                    <button type="submit" class="btn btn-primary">保存</button>
                                    <button type="button" class="btn btn-secondary" onclick="window.history.back();">取消</button>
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
            document.querySelector('.sidebar-menu li[data-menu="digitizationTask"]').classList.add('active');
            
            // 表单提交处理
            const form = document.getElementById('addTaskForm');
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // 表单验证
                let isValid = true;
                const requiredFields = ['taskName', 'ancientBookId', 'responsiblePerson', 'priority'];
                
                requiredFields.forEach(fieldId => {
                    const field = document.getElementById(fieldId);
                    if (!field.value || field.value === '') {
                        isValid = false;
                        // 这里可以添加错误提示
                    }
                });
                
                // 更新进度
                const totalPages = parseInt(document.getElementById('totalPages').value) || 0;
                const completedPages = parseInt(document.getElementById('completedPages').value) || 0;
                const progress = totalPages > 0 ? Math.round((completedPages / totalPages) * 100) : 0;
                document.getElementById('progress').value = progress;
                
                if (isValid) {
                    this.submit();
                }
            });
            
            // 当已完成页数或总页数变化时自动更新进度
            document.getElementById('completedPages').addEventListener('input', updateProgress);
            document.getElementById('totalPages').addEventListener('input', updateProgress);
            
            function updateProgress() {
                const totalPages = parseInt(document.getElementById('totalPages').value) || 0;
                const completedPages = parseInt(document.getElementById('completedPages').value) || 0;
                if (totalPages > 0) {
                    const progress = Math.round((completedPages / totalPages) * 100);
                    document.getElementById('progress').value = Math.min(progress, 100);
                }
            }
        });
    </script>
</body>
</html>