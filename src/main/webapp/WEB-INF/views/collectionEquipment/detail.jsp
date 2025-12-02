<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>设备详情 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>设备详情 - ${equipment.equipmentName}</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/collectionEquipment/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                        <a href="${pageContext.request.contextPath}/collectionEquipment/edit/${equipment.id}" class="btn btn-warning" ${sessionScope.hasPermission('collectionEquipment:edit') ? '' : 'disabled'}>
                            <i class="icon-edit"></i> 编辑设备
                        </a>
                        <button id="changeStatusBtn" class="btn btn-primary" ${sessionScope.hasPermission('collectionEquipment:edit') ? '' : 'disabled'}>
                            <i class="icon-refresh"></i> 更新状态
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
                                        <label>设备编号：</label>
                                        <span>${equipment.equipmentCode}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>设备名称：</label>
                                        <span>${equipment.equipmentName}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>设备类型：</label>
                                        <span class="label type-${equipment.equipmentType.toLowerCase()}">
                                            ${equipment.equipmentType == 'SCANNER' ? '扫描仪' : 
                                              equipment.equipmentType == 'CAMERA' ? '相机' : 
                                              equipment.equipmentType == 'LIGHTING' ? '照明设备' : '计算机'}
                                        </span>
                                    </div>
                                    <div class="info-item">
                                        <label>型号：</label>
                                        <span>${equipment.model}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>品牌：</label>
                                        <span>${equipment.brand}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>序列号：</label>
                                        <span>${equipment.serialNumber}</span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="info-item">
                                        <label>当前状态：</label>
                                        <span class="label status-${equipment.status.toLowerCase()}">
                                            ${equipment.status == 'AVAILABLE' ? '可用' : 
                                              equipment.status == 'IN_USE' ? '使用中' : 
                                              equipment.status == 'MAINTENANCE' ? '维护中' : '已废弃'}
                                        </span>
                                    </div>
                                    <div class="info-item">
                                        <label>购买日期：</label>
                                        <span>${equipment.purchaseDate}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>负责人：</label>
                                        <span>${equipment.responsiblePerson}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>存放位置：</label>
                                        <span>${equipment.location}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>创建时间：</label>
                                        <span>${equipment.createTime}</span>
                                    </div>
                                    <div class="info-item">
                                        <label>更新时间：</label>
                                        <span>${equipment.updateTime}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 当前使用任务 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>当前使用信息</h2>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty equipment.currentTask}">
                                <div class="task-info">
                                    <h3>正在使用的任务</h3>
                                    <div class="task-details">
                                        <div class="task-item">
                                            <label>任务名称：</label>
                                            <a href="${pageContext.request.contextPath}/digitizationTask/detail/${equipment.currentTask.id}" target="_blank">
                                                ${equipment.currentTask.taskName}
                                            </a>
                                        </div>
                                        <div class="task-item">
                                            <label>任务编号：</label>
                                            <span>${equipment.currentTask.taskCode}</span>
                                        </div>
                                        <div class="task-item">
                                            <label>开始使用时间：</label>
                                            <span>${equipment.useStartTime}</span>
                                        </div>
                                        <div class="task-item">
                                            <label>使用人：</label>
                                            <span>${equipment.currentUser}</span>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                            <c:if test="${empty equipment.currentTask}">
                                <div class="no-task">设备当前未被使用</div>
                            </c:if>
                        </div>
                    </div>
                    
                    <!-- 技术参数 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>技术参数</h2>
                        </div>
                        <div class="card-body">
                            <div class="tech-params">
                                <div class="param-item">
                                    <label>分辨率：</label>
                                    <span>${equipment.resolution}</span>
                                </div>
                                <div class="param-item">
                                    <label>色彩模式：</label>
                                    <span>${equipment.colorMode}</span>
                                </div>
                                <div class="param-item">
                                    <label>接口类型：</label>
                                    <span>${equipment.interfaceType}</span>
                                </div>
                                <div class="param-item">
                                    <label>功率：</label>
                                    <span>${equipment.power}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 维护记录 -->
                    <div class="card">
                        <div class="card-header">
                            <h2>维护记录</h2>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>维护日期</th>
                                            <th>维护内容</th>
                                            <th>维护人</th>
                                            <th>维护状态</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${equipment.maintenanceRecords}" var="record">
                                            <tr>
                                                <td>${record.maintenanceDate}</td>
                                                <td>${record.maintenanceContent}</td>
                                                <td>${record.maintenancePerson}</td>
                                                <td>${record.status == 'COMPLETED' ? '已完成' : '进行中'}</td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty equipment.maintenanceRecords}">
                                            <tr>
                                                <td colspan="4" class="text-center">暂无维护记录</td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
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
                                ${equipment.remarks}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- 状态更新模态框 -->
    <div class="modal" id="statusModal" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">更新设备状态</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <form id="statusForm" action="${pageContext.request.contextPath}/collectionEquipment/updateStatus" method="post">
                    <input type="hidden" name="id" value="${equipment.id}">
                    <div class="modal-body">
                        <div class="form-group">
                            <label for="newStatus">新状态</label>
                            <select class="form-control" id="newStatus" name="status" required>
                                <option value="AVAILABLE">可用</option>
                                <option value="IN_USE">使用中</option>
                                <option value="MAINTENANCE">维护中</option>
                                <option value="DISCARDED">已废弃</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="statusRemark">备注</label>
                            <textarea class="form-control" id="statusRemark" name="statusRemark" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">取消</button>
                        <button type="submit" class="btn btn-primary">确认更新</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/static/js/main.js"></script>
    <script>
        // 页面特定的脚本
        document.addEventListener('DOMContentLoaded', function() {
            // 高亮当前菜单项
            document.querySelector('.sidebar-menu li[data-menu="collectionEquipment"]').classList.add('active');
            
            // 状态更新按钮点击事件
            document.getElementById('changeStatusBtn').addEventListener('click', function() {
                document.getElementById('statusModal').style.display = 'block';
            });
            
            // 关闭模态框
            document.querySelector('#statusModal .close').addEventListener('click', function() {
                document.getElementById('statusModal').style.display = 'none';
            });
            
            // 点击模态框外部关闭
            window.addEventListener('click', function(event) {
                const modal = document.getElementById('statusModal');
                if (event.target === modal) {
                    modal.style.display = 'none';
                }
            });
            
            // 表单提交
            document.getElementById('statusForm').addEventListener('submit', function(e) {
                e.preventDefault();
                this.submit();
            });
        });
    </script>
</body>
</html>