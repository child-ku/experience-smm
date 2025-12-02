<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>数字化任务列表 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>数字化任务管理</h1>
                    <div class="header-actions">
                        <button id="addTaskBtn" class="btn btn-primary" ${sessionScope.hasPermission('digitizationTask:add') ? '' : 'disabled'}>
                            <i class="icon-plus"></i> 新增任务
                        </button>
                        <button id="batchDeleteBtn" class="btn btn-danger" ${sessionScope.hasPermission('digitizationTask:delete') ? '' : 'disabled'}>
                            <i class="icon-trash"></i> 批量删除
                        </button>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-body">
                            <!-- 搜索筛选表单 -->
                            <form action="${pageContext.request.contextPath}/digitizationTask/list" method="get" class="search-form">
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <input type="text" class="form-control" name="taskName" placeholder="任务名称" value="${param.taskName}">
                                        </div>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <input type="text" class="form-control" name="ancientBookName" placeholder="关联古籍" value="${param.ancientBookName}">
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <select class="form-control" name="status">
                                                <option value="">全部状态</option>
                                                <option value="PENDING" ${param.status == 'PENDING' ? 'selected' : ''}>待开始</option>
                                                <option value="IN_PROGRESS" ${param.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                                                <option value="COMPLETED" ${param.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                                                <option value="PAUSED" ${param.status == 'PAUSED' ? 'selected' : ''}>已暂停</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <select class="form-control" name="priority">
                                                <option value="">全部优先级</option>
                                                <option value="HIGH" ${param.priority == 'HIGH' ? 'selected' : ''}>高</option>
                                                <option value="MEDIUM" ${param.priority == 'MEDIUM' ? 'selected' : ''}>中</option>
                                                <option value="LOW" ${param.priority == 'LOW' ? 'selected' : ''}>低</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <button type="submit" class="btn btn-primary btn-block">
                                                <i class="icon-search"></i> 搜索
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </form>
                            
                            <!-- 任务列表表格 -->
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead>
                                        <tr>
                                            <th>
                                                <input type="checkbox" id="selectAll">
                                            </th>
                                            <th>任务编号</th>
                                            <th>任务名称</th>
                                            <th>关联古籍</th>
                                            <th>负责人</th>
                                            <th>优先级</th>
                                            <th>状态</th>
                                            <th>开始日期</th>
                                            <th>完成日期</th>
                                            <th>进度</th>
                                            <th>操作</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${pageInfo.list}" var="task">
                                            <tr>
                                                <td>
                                                    <input type="checkbox" name="taskIds" value="${task.id}">
                                                </td>
                                                <td>${task.taskCode}</td>
                                                <td>${task.taskName}</td>
                                                <td>
                                                    <a href="${pageContext.request.contextPath}/ancientBook/detail/${task.ancientBook.id}" target="_blank">
                                                        ${task.ancientBook.bookName}
                                                    </a>
                                                </td>
                                                <td>${task.responsiblePerson}</td>
                                                <td>
                                                    <span class="label priority-${task.priority.toLowerCase()}">${task.priority == 'HIGH' ? '高' : task.priority == 'MEDIUM' ? '中' : '低'}</span>
                                                </td>
                                                <td>
                                                    <span class="label status-${task.status.toLowerCase()}">
                                                        ${task.status == 'PENDING' ? '待开始' : 
                                                          task.status == 'IN_PROGRESS' ? '进行中' : 
                                                          task.status == 'COMPLETED' ? '已完成' : '已暂停'}
                                                    </span>
                                                </td>
                                                <td>${task.startDate}</td>
                                                <td>${task.completionDate}</td>
                                                <td>
                                                    <div class="progress">
                                                        <div class="progress-bar" style="width: ${task.progress}%" aria-valuenow="${task.progress}" aria-valuemin="0" aria-valuemax="100">
                                                            ${task.progress}%
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="btn-group">
                                                        <a href="${pageContext.request.contextPath}/digitizationTask/detail/${task.id}" class="btn btn-sm btn-info">查看</a>
                                                        <a href="${pageContext.request.contextPath}/digitizationTask/edit/${task.id}" class="btn btn-sm btn-warning" ${sessionScope.hasPermission('digitizationTask:edit') ? '' : 'disabled'}>编辑</a>
                                                        <button class="btn btn-sm btn-danger delete-btn" data-id="${task.id}" ${sessionScope.hasPermission('digitizationTask:delete') ? '' : 'disabled'}>删除</button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                            
                            <!-- 分页控件 -->
                            <div class="pagination-wrapper">
                                <div class="pagination-info">
                                    共 ${pageInfo.total} 条记录，第 ${pageInfo.pageNum} / ${pageInfo.pages} 页
                                </div>
                                <ul class="pagination">
                                    <li class="${pageInfo.hasPreviousPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/digitizationTask/list?pageNum=1&taskName=${param.taskName}&ancientBookName=${param.ancientBookName}&status=${param.status}&priority=${param.priority}">首页</a>
                                    </li>
                                    <li class="${pageInfo.hasPreviousPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/digitizationTask/list?pageNum=${pageInfo.pageNum-1}&taskName=${param.taskName}&ancientBookName=${param.ancientBookName}&status=${param.status}&priority=${param.priority}">上一页</a>
                                    </li>
                                    <c:forEach begin="${pageInfo.navigateFirstPage}" end="${pageInfo.navigateLastPage}" var="i">
                                        <li class="${i == pageInfo.pageNum ? 'active' : ''}">
                                            <a href="${pageContext.request.contextPath}/digitizationTask/list?pageNum=${i}&taskName=${param.taskName}&ancientBookName=${param.ancientBookName}&status=${param.status}&priority=${param.priority}">${i}</a>
                                        </li>
                                    </c:forEach>
                                    <li class="${pageInfo.hasNextPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/digitizationTask/list?pageNum=${pageInfo.pageNum+1}&taskName=${param.taskName}&ancientBookName=${param.ancientBookName}&status=${param.status}&priority=${param.priority}">下一页</a>
                                    </li>
                                    <li class="${pageInfo.hasNextPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/digitizationTask/list?pageNum=${pageInfo.pages}&taskName=${param.taskName}&ancientBookName=${param.ancientBookName}&status=${param.status}&priority=${param.priority}">末页</a>
                                    </li>
                                </ul>
                            </div>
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
            
            // 全选/取消全选
            const selectAll = document.getElementById('selectAll');
            const checkboxes = document.querySelectorAll('input[name="taskIds"]');
            
            selectAll.addEventListener('change', function() {
                checkboxes.forEach(checkbox => {
                    checkbox.checked = this.checked;
                });
            });
            
            // 新增任务按钮点击事件
            document.getElementById('addTaskBtn').addEventListener('click', function() {
                window.location.href = '${pageContext.request.contextPath}/digitizationTask/add';
            });
            
            // 批量删除按钮点击事件
            document.getElementById('batchDeleteBtn').addEventListener('click', function() {
                const selectedIds = Array.from(checkboxes)
                    .filter(checkbox => checkbox.checked)
                    .map(checkbox => checkbox.value);
                
                if (selectedIds.length === 0) {
                    showMessage('请至少选择一个任务进行删除', 'warning');
                    return;
                }
                
                if (confirm('确定要删除选中的 ' + selectedIds.length + ' 个任务吗？')) {
                    window.location.href = '${pageContext.request.contextPath}/digitizationTask/deleteBatch?ids=' + selectedIds.join(',');
                }
            });
            
            // 单行删除按钮点击事件
            document.querySelectorAll('.delete-btn').forEach(btn => {
                btn.addEventListener('click', function() {
                    const taskId = this.getAttribute('data-id');
                    if (confirm('确定要删除这个任务吗？')) {
                        window.location.href = '${pageContext.request.contextPath}/digitizationTask/delete/' + taskId;
                    }
                });
            });
        });
    </script>
</body>
</html>