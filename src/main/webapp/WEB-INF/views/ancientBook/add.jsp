<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加古籍 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>添加古籍</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/ancientBook/list" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回列表
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/ancientBook/save" method="post" id="addForm">
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="bookName">古籍名称 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="bookName" name="bookName" required placeholder="请输入古籍名称">
                                            <div id="bookName-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="author">作者</label>
                                            <input type="text" class="form-control" id="author" name="author" placeholder="请输入作者姓名">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="era">年代</label>
                                            <input type="text" class="form-control" id="era" name="era" placeholder="请输入创作年代">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="category">分类 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="category" name="category" required>
                                                <option value="">请选择分类</option>
                                                <option value="经部">经部</option>
                                                <option value="史部">史部</option>
                                                <option value="子部">子部</option>
                                                <option value="集部">集部</option>
                                            </select>
                                            <div id="category-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="collectionCode">收藏编号 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="collectionCode" name="collectionCode" required placeholder="请输入收藏编号">
                                            <div id="collectionCode-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="version">版本</label>
                                            <input type="text" class="form-control" id="version" name="version" placeholder="请输入版本信息">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="pageCount">页数</label>
                                            <input type="number" class="form-control" id="pageCount" name="pageCount" min="1" placeholder="请输入页数">
                                        </div>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="preservationCondition">保存状况 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="preservationCondition" name="preservationCondition" required>
                                                <option value="">请选择保存状况</option>
                                                <option value="EXCELLENT">完好</option>
                                                <option value="GOOD">良好</option>
                                                <option value="FAIR">一般</option>
                                                <option value="POOR">较差</option>
                                            </select>
                                            <div id="preservationCondition-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="digitizationStatus">数字化状态</label>
                                            <select class="form-control" id="digitizationStatus" name="digitizationStatus">
                                                <option value="NOT_STARTED">未开始</option>
                                                <option value="IN_PROGRESS">进行中</option>
                                                <option value="COMPLETED">已完成</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="collectionDate">收藏日期</label>
                                            <input type="date" class="form-control" id="collectionDate" name="collectionDate">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="source">来源</label>
                                            <input type="text" class="form-control" id="source" name="source" placeholder="请输入古籍来源">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="responsiblePerson">负责人</label>
                                            <input type="text" class="form-control" id="responsiblePerson" name="responsiblePerson" placeholder="请输入负责人姓名">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-group">
                                    <label for="description">内容简介</label>
                                    <textarea class="form-control" id="description" name="description" rows="4" placeholder="请输入内容简介"></textarea>
                                </div>
                                
                                <div class="form-group">
                                    <label for="characteristics">特征描述</label>
                                    <textarea class="form-control" id="characteristics" name="characteristics" rows="4" placeholder="请输入古籍特征描述"></textarea>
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
            document.querySelector('.sidebar-menu li[data-menu="ancientBook"]').classList.add('active');
            
            // 表单提交处理
            const form = document.getElementById('addForm');
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // 表单验证
                let isValid = true;
                
                // 验证古籍名称
                const bookName = document.getElementById('bookName');
                if (!bookName.value.trim()) {
                    document.getElementById('bookName-error').textContent = '请输入古籍名称';
                    isValid = false;
                } else {
                    document.getElementById('bookName-error').textContent = '';
                }
                
                // 验证分类
                const category = document.getElementById('category');
                if (!category.value) {
                    document.getElementById('category-error').textContent = '请选择分类';
                    isValid = false;
                } else {
                    document.getElementById('category-error').textContent = '';
                }
                
                // 验证收藏编号
                const collectionCode = document.getElementById('collectionCode');
                if (!collectionCode.value.trim()) {
                    document.getElementById('collectionCode-error').textContent = '请输入收藏编号';
                    isValid = false;
                } else {
                    document.getElementById('collectionCode-error').textContent = '';
                }
                
                // 验证保存状况
                const preservationCondition = document.getElementById('preservationCondition');
                if (!preservationCondition.value) {
                    document.getElementById('preservationCondition-error').textContent = '请选择保存状况';
                    isValid = false;
                } else {
                    document.getElementById('preservationCondition-error').textContent = '';
                }
                
                if (isValid) {
                    this.submit();
                }
            });
        });
    </script>
</body>
</html>