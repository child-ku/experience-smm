<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑设备 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>编辑设备 - ${equipment.equipmentName}</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/collectionEquipment/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                        <a href="${pageContext.request.contextPath}/collectionEquipment/detail/${equipment.id}" class="btn btn-info">
                            <i class="icon-eye"></i> 查看详情
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-header">
                            <h2>设备信息编辑</h2>
                        </div>
                        <div class="card-body">
                            <form id="editForm" action="${pageContext.request.contextPath}/collectionEquipment/update" method="post" class="form-horizontal">
                                <input type="hidden" name="id" value="${equipment.id}">
                                
                                <div class="form-section">
                                    <h3>基本信息</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="equipmentCode" class="required">设备编号</label>
                                            <input type="text" class="form-control" id="equipmentCode" name="equipmentCode" value="${equipment.equipmentCode}" required>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="equipmentName" class="required">设备名称</label>
                                            <input type="text" class="form-control" id="equipmentName" name="equipmentName" value="${equipment.equipmentName}" required>
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="equipmentType" class="required">设备类型</label>
                                            <select class="form-control" id="equipmentType" name="equipmentType" required>
                                                <option value="SCANNER" ${equipment.equipmentType == 'SCANNER' ? 'selected' : ''}>扫描仪</option>
                                                <option value="CAMERA" ${equipment.equipmentType == 'CAMERA' ? 'selected' : ''}>相机</option>
                                                <option value="LIGHTING" ${equipment.equipmentType == 'LIGHTING' ? 'selected' : ''}>照明设备</option>
                                                <option value="COMPUTER" ${equipment.equipmentType == 'COMPUTER' ? 'selected' : ''}>计算机</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="model" class="required">型号</label>
                                            <input type="text" class="form-control" id="model" name="model" value="${equipment.model}" required>
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="brand">品牌</label>
                                            <input type="text" class="form-control" id="brand" name="brand" value="${equipment.brand}">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="serialNumber">序列号</label>
                                            <input type="text" class="form-control" id="serialNumber" name="serialNumber" value="${equipment.serialNumber}">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="status" class="required">状态</label>
                                            <select class="form-control" id="status" name="status" required>
                                                <option value="AVAILABLE" ${equipment.status == 'AVAILABLE' ? 'selected' : ''}>可用</option>
                                                <option value="IN_USE" ${equipment.status == 'IN_USE' ? 'selected' : ''}>使用中</option>
                                                <option value="MAINTENANCE" ${equipment.status == 'MAINTENANCE' ? 'selected' : ''}>维护中</option>
                                                <option value="DISCARDED" ${equipment.status == 'DISCARDED' ? 'selected' : ''}>已废弃</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="purchaseDate">购买日期</label>
                                            <input type="date" class="form-control" id="purchaseDate" name="purchaseDate" value="${equipment.purchaseDate}">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>位置与责任人</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="responsiblePerson">负责人</label>
                                            <input type="text" class="form-control" id="responsiblePerson" name="responsiblePerson" value="${equipment.responsiblePerson}">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="location">存放位置</label>
                                            <input type="text" class="form-control" id="location" name="location" value="${equipment.location}">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>技术参数</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="resolution">分辨率</label>
                                            <input type="text" class="form-control" id="resolution" name="resolution" value="${equipment.resolution}">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="colorMode">色彩模式</label>
                                            <input type="text" class="form-control" id="colorMode" name="colorMode" value="${equipment.colorMode}">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="interfaceType">接口类型</label>
                                            <input type="text" class="form-control" id="interfaceType" name="interfaceType" value="${equipment.interfaceType}">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="power">功率</label>
                                            <input type="text" class="form-control" id="power" name="power" value="${equipment.power}">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>其他信息</h3>
                                    
                                    <div class="form-group">
                                        <label for="remarks">备注</label>
                                        <textarea class="form-control" id="remarks" name="remarks" rows="4">${equipment.remarks}</textarea>
                                    </div>
                                </div>
                                
                                <div class="form-actions">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="icon-save"></i> 保存更改
                                    </button>
                                    <button type="reset" class="btn btn-secondary">
                                        <i class="icon-refresh"></i> 重置
                                    </button>
                                    <a href="${pageContext.request.contextPath}/collectionEquipment/list" class="btn btn-danger">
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
            document.querySelector('.sidebar-menu li[data-menu="collectionEquipment"]').classList.add('active');
            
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
                
                // 设备编号格式验证（示例：EQU001）
                const equipmentCodeField = document.getElementById('equipmentCode');
                const codePattern = /^[A-Z]{3}\d{3}$/;
                
                if (equipmentCodeField.value.trim() && !codePattern.test(equipmentCodeField.value.trim())) {
                    isValid = false;
                    equipmentCodeField.classList.add('is-invalid');
                    
                    let errorElement = equipmentCodeField.nextElementSibling;
                    if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                        errorElement = document.createElement('div');
                        errorElement.className = 'invalid-feedback';
                        errorElement.textContent = '设备编号格式应为：三个大写字母后跟三个数字';
                        equipmentCodeField.parentNode.appendChild(errorElement);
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
            
            // 设备编号字段特殊验证
            document.getElementById('equipmentCode').addEventListener('blur', function() {
                const codePattern = /^[A-Z]{3}\d{3}$/;
                if (this.value.trim() && !codePattern.test(this.value.trim())) {
                    this.classList.add('is-invalid');
                    
                    let errorElement = this.nextElementSibling;
                    if (!errorElement || !errorElement.classList.contains('invalid-feedback')) {
                        errorElement = document.createElement('div');
                        errorElement.className = 'invalid-feedback';
                        errorElement.textContent = '设备编号格式应为：三个大写字母后跟三个数字';
                        this.parentNode.appendChild(errorElement);
                    }
                }
            });
        });
    </script>
</body>
</html>