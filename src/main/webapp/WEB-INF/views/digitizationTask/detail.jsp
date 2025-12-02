<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>任务详情 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>任务详情 - ${task.taskName}</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/digitizationTask/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                        <a href="${pageContext.request.contextPath}/digitizationTask/edit/${task.id}" class="btn btn-warning" ${sessionScope.hasPermission('digitizationTask:edit') ? '' : 'disabled'}>
                            <i class="icon-edit"></i> 编辑任务
                        </a>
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
                                        <label>任务编号：</label>
                                        <span>${task.taskCode}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>任务名称：</label>
                                        <span>${task.taskName}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>关联古籍：</label>
                                        <a href="${pageContext.request.contextPath}/ancientBook/detail/${task.ancientBook.id}" target="_blank">
                                            ${task.ancientBook.bookName}
                                        </a>
                                    </div>
                                    <div class="info-item">
                                        <label>负责人：</label>
                                        <span>${task.responsiblePerson}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>优先级：</label>
                                        <span class="label priority-${task.priority.toLowerCase()}">${task.priority == 'HIGH' ? '高' : task.priority == 'MEDIUM' ? '中' : '低'}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>状态：</label>
                                        <span class="label status-${task.status.toLowerCase()}">
                                            ${task.status == 'PENDING' ? '待开始' : 
                                              task.status == 'IN_PROGRESS' ? '进行中' : 
                                              task.status == 'COMPLETED' ? '已完成' : '已暂停'}
                                        </span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="info-item">
                                        <label>计划开始日期：</label>
                                        <span>${task.planStartDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>实际开始日期：</label>
                                        <span>${task.startDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>计划完成日期：</label>
                                        <span>${task.planCompletionDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>实际完成日期：</label>
                                        <span>${task.completionDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>创建时间：</label>
                                        <span>${task.createTime}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>更新时间：</label>
                                        <span>${task.updateTime}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 进度信息 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>进度信息</h2>
                        </div>
                        <div class="card-body">
                            <div class="progress-info">
                                <div class="progress-label">
                                    <span>当前进度：${task.progress}%</span>
                                    <span>已完成 ${task.completedPages}/${task.totalPages} 页</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: ${task.progress}%" aria-valuenow="${task.progress}" aria-valuemin="0" aria-valuemax="100">
                                        ${task.progress}%
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 任务描述 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>任务描述</h2>
                        </div>
                        <div class="card-body">
                            <div class="description-content">
                                ${task.description}
                            </div>
                        </div>
                    </div>
                    
                    <!-- 采集设备 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>使用设备</h2>
                        </div>
                        <div class="card-body">
                            <div class="equipment-list">
                                <c:forEach items="${task.equipments}" var="equipment">
                                    <div class="equipment-item">
                                        <span class="equipment-name">${equipment.equipmentName}</span>
                                        <span class="equipment-type">(${equipment.equipmentType})</span>
                                        <span class="equipment-status">- ${equipment.status == 'AVAILABLE' ? '可用' : '使用中'}</span>
                                    </div>
                                </c:forEach>
                                <c:if test="${empty task.equipments}">
                                    <div class="no-equipment">暂无关联设备</div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 备注信息 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>备注信息</h2>
                        </div>
                        <div class="card-body">
                            <div class="remarks-content">
                                ${task.remarks}
                            </div>
                        </div>
                    </div>
                    
                    <!-- 操作日志 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>操作日志</h2>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>操作人</th>
                                            <th>操作内容</th>
                                            <th>操作时间</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${task.operationLogs}" var="log">
                                            <tr>
                                                <td>${log.operator}</td>
                                                <td>${log.operationContent}</td>
                                                <td>${log.operationTime}</td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty task.operationLogs}">
                                            <tr>
                                                <td colspan="3" class="text-center">暂无操作日志</td>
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
    
    <script src="${pageContext.request.contextPath}/static/js/main.js"></script>
    <script>
        // 页面特定的脚本
        document.addEventListener('DOMContentLoaded', function() {
            // 高亮当前菜单项
            document.querySelector('.sidebar-menu li[data-menu="digitizationTask"]').classList.add('active');
        });
    </script>
</body>
</html>