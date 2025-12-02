<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>古籍详情 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>古籍详情</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/ancientBook/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                        <a href="${pageContext.request.contextPath}/ancientBook/edit/${ancientBook.id}" class="btn btn-primary" data-permission="ancientBook:edit">
                            <i class="icon-edit"></i> 编辑
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5>基本信息</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="detail-label">古籍名称：</label>
                                        <span class="detail-value">${ancientBook.bookName}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">作者：</label>
                                        <span class="detail-value">${ancientBook.author}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">年代：</label>
                                        <span class="detail-value">${ancientBook.era}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">分类：</label>
                                        <span class="badge badge-${ancientBook.category == '经部' ? 'primary' : ancientBook.category == '史部' ? 'success' : ancientBook.category == '子部' ? 'warning' : 'info'}">
                                            ${ancientBook.category}
                                        </span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">收藏编号：</label>
                                        <span class="detail-value">${ancientBook.collectionCode}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">版本：</label>
                                        <span class="detail-value">${ancientBook.version}</span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="detail-label">保存状况：</label>
                                        <span class="badge badge-${ancientBook.preservationCondition == 'EXCELLENT' ? 'success' : ancientBook.preservationCondition == 'GOOD' ? 'primary' : ancientBook.preservationCondition == 'FAIR' ? 'warning' : 'danger'}">
                                            <c:choose>
                                                <c:when test="${ancientBook.preservationCondition == 'EXCELLENT'}">完好</c:when>
                                                <c:when test="${ancientBook.preservationCondition == 'GOOD'}">良好</c:when>
                                                <c:when test="${ancientBook.preservationCondition == 'FAIR'}">一般</c:when>
                                                <c:when test="${ancientBook.preservationCondition == 'POOR'}">较差</c:when>
                                            </c:choose>
                                        </span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">数字化状态：</label>
                                        <span class="badge badge-${ancientBook.digitizationStatus == 'COMPLETED' ? 'success' : ancientBook.digitizationStatus == 'IN_PROGRESS' ? 'warning' : 'secondary'}">
                                            <c:choose>
                                                <c:when test="${ancientBook.digitizationStatus == 'NOT_STARTED'}">未开始</c:when>
                                                <c:when test="${ancientBook.digitizationStatus == 'IN_PROGRESS'}">进行中</c:when>
                                                <c:when test="${ancientBook.digitizationStatus == 'COMPLETED'}">已完成</c:when>
                                            </c:choose>
                                        </span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">页数：</label>
                                        <span class="detail-value">${ancientBook.pageCount}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">收藏日期：</label>
                                        <span class="detail-value">${ancientBook.collectionDate}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">来源：</label>
                                        <span class="detail-value">${ancientBook.source}</span>
                                    </div>
                                    <div class="form-group">
                                        <label class="detail-label">负责人：</label>
                                        <span class="detail-value">${ancientBook.responsiblePerson}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5>详细描述</h5>
                        </div>
                        <div class="card-body">
                            <div class="form-group">
                                <label class="detail-label">内容简介：</label>
                                <div class="detail-content">${ancientBook.description}</div>
                            </div>
                            <div class="form-group">
                                <label class="detail-label">特征描述：</label>
                                <div class="detail-content">${ancientBook.characteristics}</div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5>数字化任务</h5>
                            <div class="card-header-actions">
                                <c:if test="${ancientBook.digitizationStatus != 'COMPLETED'}">
                                    <a href="${pageContext.request.contextPath}/digitizationTask/add?bookId=${ancientBook.id}" class="btn btn-sm btn-warning" data-permission="digitizationTask:add">
                                        <i class="icon-plus"></i> 创建数字化任务
                                    </a>
                                </c:if>
                            </div>
                        </div>
                        <div class="card-body">
                            <c:if test="${empty digitizationTasks}">
                                <div class="text-center text-muted">暂无相关数字化任务</div>
                            </c:if>
                            <c:if test="${not empty digitizationTasks}">
                                <div class="table-responsive">
                                    <table class="table table-striped">
                                        <thead>
                                            <tr>
                                                <th>任务编号</th>
                                                <th>任务名称</th>
                                                <th>负责人</th>
                                                <th>开始日期</th>
                                                <th>预计完成日期</th>
                                                <th>实际完成日期</th>
                                                <th>进度</th>
                                                <th>状态</th>
                                                <th>操作</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${digitizationTasks}" var="task">
                                                <tr>
                                                    <td>${task.taskCode}</td>
                                                    <td>${task.taskName}</td>
                                                    <td>${task.responsiblePerson}</td>
                                                    <td>${task.startDate}</td>
                                                    <td>${task.expectedEndDate}</td>
                                                    <td>${task.actualEndDate}</td>
                                                    <td>
                                                        <div class="progress">
                                                            <div class="progress-bar" style="width: ${task.progress}%;">
                                                                ${task.progress}%
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <span class="badge badge-${task.status == 'COMPLETED' ? 'success' : task.status == 'IN_PROGRESS' ? 'warning' : 'secondary'}">
                                                            <c:choose>
                                                                <c:when test="${task.status == 'NOT_STARTED'}">未开始</c:when>
                                                                <c:when test="${task.status == 'IN_PROGRESS'}">进行中</c:when>
                                                                <c:when test="${task.status == 'COMPLETED'}">已完成</c:when>
                                                                <c:when test="${task.status == 'PAUSED'}">已暂停</c:when>
                                                            </c:choose>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <a href="${pageContext.request.contextPath}/digitizationTask/detail/${task.id}" class="btn btn-info btn-sm" title="查看详情">
                                                            <i class="icon-eye"></i>
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                        </div>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h5>备注信息</h5>
                        </div>
                        <div class="card-body">
                            <div class="form-group">
                                <label class="detail-label">备注：</label>
                                <div class="detail-content">${ancientBook.remarks}</div>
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
            document.querySelector('.sidebar-menu li[data-menu="ancientBook"]').classList.add('active');
            
            // 初始化权限控制
            applyPermissionBasedDisplay();
        });
    </script>
</body>
</html>