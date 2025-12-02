<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>采集设备列表 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>采集设备管理</h1>
                    <div class="header-actions">
                        <button id="addEquipmentBtn" class="btn btn-primary" ${sessionScope.hasPermission('collectionEquipment:add') ? '' : 'disabled'}>
                            <i class="icon-plus"></i> 新增设备
                        </button>
                        <button id="batchDeleteBtn" class="btn btn-danger" ${sessionScope.hasPermission('collectionEquipment:delete') ? '' : 'disabled'}>
                            <i class="icon-trash"></i> 批量删除
                        </button>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-body">
                            <!-- 搜索筛选表单 -->
                            <form action="${pageContext.request.contextPath}/collectionEquipment/list" method="get" class="search-form">
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <input type="text" class="form-control" name="equipmentName" placeholder="设备名称" value="${param.equipmentName}">
                                        </div>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="form-group">
                                            <input type="text" class="form-control" name="equipmentCode" placeholder="设备编号" value="${param.equipmentCode}">
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <select class="form-control" name="equipmentType">
                                                <option value="">全部类型</option>
                                                <option value="SCANNER" ${param.equipmentType == 'SCANNER' ? 'selected' : ''}>扫描仪</option>
                                                <option value="CAMERA" ${param.equipmentType == 'CAMERA' ? 'selected' : ''}>相机</option>
                                                <option value="LIGHTING" ${param.equipmentType == 'LIGHTING' ? 'selected' : ''}>照明设备</option>
                                                <option value="COMPUTER" ${param.equipmentType == 'COMPUTER' ? 'selected' : ''}>计算机</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="form-group">
                                            <select class="form-control" name="status">
                                                <option value="">全部状态</option>
                                                <option value="AVAILABLE" ${param.status == 'AVAILABLE' ? 'selected' : ''}>可用</option>
                                                <option value="IN_USE" ${param.status == 'IN_USE' ? 'selected' : ''}>使用中</option>
                                                <option value="MAINTENANCE" ${param.status == 'MAINTENANCE' ? 'selected' : ''}>维护中</option>
                                                <option value="DISCARDED" ${param.status == 'DISCARDED' ? 'selected' : ''}>已废弃</option>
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
                            
                            <!-- 设备列表表格 -->
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead>
                                        <tr>
                                            <th>
                                                <input type="checkbox" id="selectAll">
                                            </th>
                                            <th>设备编号</th>
                                            <th>设备名称</th>
                                            <th>设备类型</th>
                                            <th>型号</th>
                                            <th>购买日期</th>
                                            <th>状态</th>
                                            <th>当前使用任务</th>
                                            <th>负责人</th>
                                            <th>操作</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${pageInfo.list}" var="equipment">
                                            <tr>
                                                <td>
                                                    <input type="checkbox" name="equipmentIds" value="${equipment.id}">
                                                </td>
                                                <td>${equipment.equipmentCode}</td>
                                                <td>${equipment.equipmentName}</td>
                                                <td>
                                                    <span class="label type-${equipment.equipmentType.toLowerCase()}">
                                                        ${equipment.equipmentType == 'SCANNER' ? '扫描仪' : 
                                                          equipment.equipmentType == 'CAMERA' ? '相机' : 
                                                          equipment.equipmentType == 'LIGHTING' ? '照明设备' : '计算机'}
                                                    </span>
                                                </td>
                                                <td>${equipment.model}</td>
                                                <td>${equipment.purchaseDate}</td>
                                                <td>
                                                    <span class="label status-${equipment.status.toLowerCase()}">
                                                        ${equipment.status == 'AVAILABLE' ? '可用' : 
                                                          equipment.status == 'IN_USE' ? '使用中' : 
                                                          equipment.status == 'MAINTENANCE' ? '维护中' : '已废弃'}
                                                    </span>
                                                </td>
                                                <td>
                                                    <c:if test="${not empty equipment.currentTask}">
                                                        <a href="${pageContext.request.contextPath}/digitizationTask/detail/${equipment.currentTask.id}" target="_blank">
                                                            ${equipment.currentTask.taskName}
                                                        </a>
                                                    </c:if>
                                                    <c:if test="${empty equipment.currentTask}">无</c:if>
                                                </td>
                                                <td>${equipment.responsiblePerson}</td>
                                                <td>
                                                    <div class="btn-group">
                                                        <a href="${pageContext.request.contextPath}/collectionEquipment/detail/${equipment.id}" class="btn btn-sm btn-info">查看</a>
                                                        <a href="${pageContext.request.contextPath}/collectionEquipment/edit/${equipment.id}" class="btn btn-sm btn-warning" ${sessionScope.hasPermission('collectionEquipment:edit') ? '' : 'disabled'}>编辑</a>
                                                        <button class="btn btn-sm btn-danger delete-btn" data-id="${equipment.id}" ${sessionScope.hasPermission('collectionEquipment:delete') ? '' : 'disabled'}>删除</button>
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
                                        <a href="${pageContext.request.contextPath}/collectionEquipment/list?pageNum=1&equipmentName=${param.equipmentName}&equipmentCode=${param.equipmentCode}&equipmentType=${param.equipmentType}&status=${param.status}">首页</a>
                                    </li>
                                    <li class="${pageInfo.hasPreviousPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/collectionEquipment/list?pageNum=${pageInfo.pageNum-1}&equipmentName=${param.equipmentName}&equipmentCode=${param.equipmentCode}&equipmentType=${param.equipmentType}&status=${param.status}">上一页</a>
                                    </li>
                                    <c:forEach begin="${pageInfo.navigateFirstPage}" end="${pageInfo.navigateLastPage}" var="i">
                                        <li class="${i == pageInfo.pageNum ? 'active' : ''}">
                                            <a href="${pageContext.request.contextPath}/collectionEquipment/list?pageNum=${i}&equipmentName=${param.equipmentName}&equipmentCode=${param.equipmentCode}&equipmentType=${param.equipmentType}&status=${param.status}">${i}</a>
                                        </li>
                                    </c:forEach>
                                    <li class="${pageInfo.hasNextPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/collectionEquipment/list?pageNum=${pageInfo.pageNum+1}&equipmentName=${param.equipmentName}&equipmentCode=${param.equipmentCode}&equipmentType=${param.equipmentType}&status=${param.status}">下一页</a>
                                    </li>
                                    <li class="${pageInfo.hasNextPage ? '' : 'disabled'}">
                                        <a href="${pageContext.request.contextPath}/collectionEquipment/list?pageNum=${pageInfo.pages}&equipmentName=${param.equipmentName}&equipmentCode=${param.equipmentCode}&equipmentType=${param.equipmentType}&status=${param.status}">末页</a>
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
            document.querySelector('.sidebar-menu li[data-menu="collectionEquipment"]').classList.add('active');
            
            // 全选/取消全选
            const selectAll = document.getElementById('selectAll');
            const checkboxes = document.querySelectorAll('input[name="equipmentIds"]');
            
            selectAll.addEventListener('change', function() {
                checkboxes.forEach(checkbox => {
                    checkbox.checked = this.checked;
                });
            });
            
            // 新增设备按钮点击事件
            document.getElementById('addEquipmentBtn').addEventListener('click', function() {
                window.location.href = '${pageContext.request.contextPath}/collectionEquipment/add';
            });
            
            // 批量删除按钮点击事件
            document.getElementById('batchDeleteBtn').addEventListener('click', function() {
                const selectedIds = Array.from(checkboxes)
                    .filter(checkbox => checkbox.checked)
                    .map(checkbox => checkbox.value);
                
                if (selectedIds.length === 0) {
                    showMessage('请至少选择一个设备进行删除', 'warning');
                    return;
                }
                
                if (confirm('确定要删除选中的 ' + selectedIds.length + ' 个设备吗？')) {
                    window.location.href = '${pageContext.request.contextPath}/collectionEquipment/deleteBatch?ids=' + selectedIds.join(',');
                }
            });
            
            // 单行删除按钮点击事件
            document.querySelectorAll('.delete-btn').forEach(btn => {
                btn.addEventListener('click', function() {
                    const equipmentId = this.getAttribute('data-id');
                    if (confirm('确定要删除这个设备吗？')) {
                        window.location.href = '${pageContext.request.contextPath}/collectionEquipment/delete/' + equipmentId;
                    }
                });
            });
        });
    </script>
</body>
</html>