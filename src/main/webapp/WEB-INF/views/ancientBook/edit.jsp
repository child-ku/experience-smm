<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑古籍 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>编辑古籍</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/ancientBook/detail/${ancientBook.id}" class="btn btn-secondary">
                            <i class="icon-arrow-left"></i> 返回详情
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <div class="card">
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/ancientBook/update" method="post" id="editForm">
                                <input type="hidden" name="id" value="${ancientBook.id}">
                                
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="bookName">古籍名称 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="bookName" name="bookName" value="${ancientBook.bookName}" required>
                                            <div id="bookName-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="author">作者</label>
                                            <input type="text" class="form-control" id="author" name="author" value="${ancientBook.author}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="era">年代</label>
                                            <input type="text" class="form-control" id="era" name="era" value="${ancientBook.era}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="category">分类 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="category" name="category" required>
                                                <option value="">请选择分类</option>
                                                <option value="经部" ${ancientBook.category == '经部' ? 'selected' : ''}>经部</option>
                                                <option value="史部" ${ancientBook.category == '史部' ? 'selected' : ''}>史部</option>
                                                <option value="子部" ${ancientBook.category == '子部' ? 'selected' : ''}>子部</option>
                                                <option value="集部" ${ancientBook.category == '集部' ? 'selected' : ''}>集部</option>
                                            </select>
                                            <div id="category-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="collectionCode">收藏编号 <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="collectionCode" name="collectionCode" value="${ancientBook.collectionCode}" required>
                                            <div id="collectionCode-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="version">版本</label>
                                            <input type="text" class="form-control" id="version" name="version" value="${ancientBook.version}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="pageCount">页数</label>
                                            <input type="number" class="form-control" id="pageCount" name="pageCount" value="${ancientBook.pageCount}" min="1">
                                        </div>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="preservationCondition">保存状况 <span class="text-danger">*</span></label>
                                            <select class="form-control" id="preservationCondition" name="preservationCondition" required>
                                                <option value="">请选择保存状况</option>
                                                <option value="EXCELLENT" ${ancientBook.preservationCondition == 'EXCELLENT' ? 'selected' : ''}>完好</option>
                                                <option value="GOOD" ${ancientBook.preservationCondition == 'GOOD' ? 'selected' : ''}>良好</option>
                                                <option value="FAIR" ${ancientBook.preservationCondition == 'FAIR' ? 'selected' : ''}>一般</option>
                                                <option value="POOR" ${ancientBook.preservationCondition == 'POOR' ? 'selected' : ''}>较差</option>
                                            </select>
                                            <div id="preservationCondition-error" class="error-message"></div>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="digitizationStatus">数字化状态</label>
                                            <select class="form-control" id="digitizationStatus" name="digitizationStatus">
                                                <option value="NOT_STARTED" ${ancientBook.digitizationStatus == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>
                                                <option value="IN_PROGRESS" ${ancientBook.digitizationStatus == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                                                <option value="COMPLETED" ${ancientBook.digitizationStatus == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                                            </select>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="collectionDate">收藏日期</label>
                                            <input type="date" class="form-control" id="collectionDate" name="collectionDate" value="${ancientBook.collectionDate}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="source">来源</label>
                                            <input type="text" class="form-control" id="source" name="source" value="${ancientBook.source}">
                                        </div>
                                        
                                        <div class="form-group">
                                            <label for="responsiblePerson">负责人</label>
                                            <input type="text" class="form-control" id="responsiblePerson" name="responsiblePerson" value="${ancientBook.responsiblePerson}">
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-group">
                                    <label for="description">内容简介</label>
                                    <textarea class="form-control" id="description" name="description" rows="4">${ancientBook.description}</textarea>
                                </div>
                                
                                <div class="form-group">
                                    <label for="characteristics">特征描述</label>
                                    <textarea class="form-control" id="characteristics" name="characteristics" rows="4">${ancientBook.characteristics}</textarea>
                                </div>
                                
                                <div class="form-group">
                                    <label for="remarks">备注</label>
                                    <textarea class="form-control" id="remarks" name="remarks" rows="3">${ancientBook.remarks}</textarea>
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
            document.querySelector('.sidebar-menu li[data-menu="ancientBook"]').classList.add('active');
            
            // 表单提交处理
            const form = document.getElementById('editForm');
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // 这里可以添加额外的表单验证逻辑
                
                // 提交表单
                this.submit();
            });
        });
    </script>
</body>
</html>