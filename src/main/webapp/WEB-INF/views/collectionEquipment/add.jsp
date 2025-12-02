<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加设备 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>添加采集设备</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/collectionEquipment/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-header">
                            <h2>设备信息录入</h2>
                        </div>
                        <div class="card-body">
                            <form id="addForm" action="${pageContext.request.contextPath}/collectionEquipment/save" method="post" class="form-horizontal">
                                
                                <div class="form-section">
                                    <h3>基本信息</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="equipmentCode" class="required">设备编号</label>
                                            <input type="text" class="form-control" id="equipmentCode" name="equipmentCode" placeholder="例如：EQU001" required>
                                            <small class="form-text text-muted">格式：三个大写字母后跟三个数字</small>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="equipmentName" class="required">设备名称</label>
                                            <input type="text" class="form-control" id="equipmentName" name="equipmentName" placeholder="请输入设备名称" required>
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="equipmentType" class="required">设备类型</label>
                                            <select class="form-control" id="equipmentType" name="equipmentType" required>
                                                <option value="">请选择设备类型</option>
                                                <option value="SCANNER">扫描仪</option>
                                                <option value="CAMERA">相机</option>
                                                <option value="LIGHTING">照明设备</option>
                                                <option value="COMPUTER">计算机</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="model" class="required">型号</label>
                                            <input type="text" class="form-control" id="model" name="model" placeholder="请输入设备型号" required>
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="brand">品牌</label>
                                            <input type="text" class="form-control" id="brand" name="brand" placeholder="请输入设备品牌">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="serialNumber">序列号</label>
                                            <input type="text" class="form-control" id="serialNumber" name="serialNumber" placeholder="请输入设备序列号">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="status" class="required">状态</label>
                                            <select class="form-control" id="status" name="status" required>
                                                <option value="AVAILABLE">可用</option>
                                                <option value="IN_USE">使用中</option>
                                                <option value="MAINTENANCE">维护中</option>
                                                <option value="DISCARDED">已废弃</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="purchaseDate">购买日期</label>
                                            <input type="date" class="form-control" id="purchaseDate" name="purchaseDate">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>位置与责任人</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="responsiblePerson">负责人</label>
                                            <input type="text" class="form-control" id="responsiblePerson" name="responsiblePerson" placeholder="请输入设备负责人">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="location">存放位置</label>
                                            <input type="text" class="form-control" id="location" name="location" placeholder="请输入存放位置">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>技术参数</h3>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="resolution">分辨率</label>
                                            <input type="text" class="form-control" id="resolution" name="resolution" placeholder="例如：600 dpi">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="colorMode">色彩模式</label>
                                            <input type="text" class="form-control" id="colorMode" name="colorMode" placeholder="例如：RGB, CMYK">
                                        </div>
                                    </div>
                                    
                                    <div class="form-row">
                                        <div class="form-group col-md-6">
                                            <label for="interfaceType">接口类型</label>
                                            <input type="text" class="form-control" id="interfaceType" name="interfaceType" placeholder="例如：USB, HDMI">
                                        </div>
                                        
                                        <div class="form-group col-md-6">
                                            <label for="power">功率</label>
                                            <input type="text" class="form-control" id="power" name="power" placeholder="例如：100W">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-section">
                                    <h3>其他信息</h3>
                                    
                                    <div class="form-group">
                                        <label for="remarks">备注</label>
                                        <textarea class="form-control" id="remarks" name="remarks" rows="4" placeholder="请输入备注信息"></textarea>
                                    </div>
                                </div>
                                
                                <div class="form-actions">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="icon-save"></i> 保存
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
            const addForm = document.getElementById('addForm');
            
            addForm.addEventListener('submit', function(e) {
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
                    if (confirm('确定要添加新设备吗？')) {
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
            
            // 设备类型选择后自动填充常用技术参数
            document.getElementById('equipmentType').addEventListener('change', function() {
                const equipmentType = this.value;
                const resolutionField = document.getElementById('resolution');
                const colorModeField = document.getElementById('colorMode');
                const interfaceTypeField = document.getElementById('interfaceType');
                
                // 只有在字段为空时才自动填充
                if (!resolutionField.value) {
                    if (equipmentType === 'SCANNER') resolutionField.value = '600 dpi';
                    else if (equipmentType === 'CAMERA') resolutionField.value = '4K';
                }
                
                if (!colorModeField.value) {
                    if (equipmentType === 'SCANNER' || equipmentType === 'CAMERA') colorModeField.value = 'RGB';
                }
                
                if (!interfaceTypeField.value) {
                    interfaceTypeField.value = 'USB';
                }
            });
        });
    </script>
</body>
</html>