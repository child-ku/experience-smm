<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑任务 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>编辑数字化任务</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/digitizationTask/detail/${task.id}" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回详情
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/digitizationTask/update" method="post" id="editTaskForm">
                                <input type="hidden" name="id" value="${task.id}">
                                
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="taskName">任务名称 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="taskName" name="taskName" value="${task.taskName}" required>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="taskCode">任务编号</label>
                                            <input type="text" class="form-control" id="taskCode" name="taskCode" value="${task.taskCode}" disabled>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="ancientBookId">关联古籍 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="ancientBookId" name="ancientBookId" required>
                                                <option value="">请选择古籍</option>
                                                <c:forEach items="${ancientBookList}" var="book">
                                                    <option value="${book.id}" ${task.ancientBook.id == book.id ? 'selected' : ''}>
                                                        ${book.bookName} - ${book.collectionCode}
                                                    </option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="responsiblePerson">负责人 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="responsiblePerson" name="responsiblePerson" value="${task.responsiblePerson}" required>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="priority">优先级 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="priority" name="priority" required>
                                                <option value="HIGH" ${task.priority == 'HIGH' ? 'selected' : ''}>高</option>
                                                <option value="MEDIUM" ${task.priority == 'MEDIUM' ? 'selected' : ''}>中</option>
                                                <option value="LOW" ${task.priority == 'LOW' ? 'selected' : ''}>低</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="status">状态</label>
                                            <select class="form-control" id="status" name="status">
                                                <option value="PENDING" ${task.status == 'PENDING' ? 'selected' : ''}>待开始</option>
                                                <option value="IN_PROGRESS" ${task.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                                                <option value="COMPLETED" ${task.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                                                <option value="PAUSED" ${task.status == 'PAUSED' ? 'selected' : ''}>已暂停</option>
                                            </select>
                                        </div>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="planStartDate">计划开始日期</label>
                                            <input type="date" class="form-control" id="planStartDate" name="planStartDate" value="${task.planStartDate}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="startDate">实际开始日期</label>
                                            <input type="date" class="form-control" id="startDate" name="startDate" value="${task.startDate}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="planCompletionDate">计划完成日期</label>
                                            <input type="date" class="form-control" id="planCompletionDate" name="planCompletionDate" value="${task.planCompletionDate}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="completionDate">实际完成日期</label>
                                            <input type="date" class="form-control" id="completionDate" name="completionDate" value="${task.completionDate}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="totalPages">总页数</label>
                                            <input type="number" class="form-control" id="totalPages" name="totalPages" value="${task.totalPages}" min="1">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="completedPages">已完成页数</label>
                                            <input type="number" class="form-control" id="completedPages" name="completedPages" value="${task.completedPages}" min="0">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="progress">进度 (%)</label>
                                            <input type="number" class="form-control" id="progress" name="progress" value="${task.progress}" min="0" max="100">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-group">
                                    <label for="description">任务描述</label>
                                    <textarea class="form-control" id="description" name="description" rows="4">${task.description}</textarea>
                                </div>
                                
                                <div class="form-group">
                                    <label for="remarks">备注</label>
                                    <textarea class="form-control" id="remarks" name="remarks" rows="3">${task.remarks}</textarea>
                                </div>
                                
                                <div class="form-actions">
                                    <button type="submit" class="btn btn-primary">保存修改</button>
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
            const form = document.getElementById('editTaskForm');
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // 这里可以添加额外的表单验证逻辑
                
                // 更新进度
                const totalPages = parseInt(document.getElementById('totalPages').value) || 0;
                const completedPages = parseInt(document.getElementById('completedPages').value) || 0;
                const progress = totalPages > 0 ? Math.round((completedPages / totalPages) * 100) : 0;
                document.getElementById('progress').value = progress;
                
                // 提交表单
                this.submit();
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