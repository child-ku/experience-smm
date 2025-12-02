<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>古籍档案管理 - 数字化古籍管理系统</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
    <div class="container">
        <%@ include file="../common/header.jsp" %>
        
        <div class="main-wrapper">
            <%@ include file="../common/sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-header">
                    <h1>古籍档案管理</h1>
                    <div class="header-actions">
                        <a href="${pageContext.request.contextPath}/ancientBook/add" class="btn btn-primary" data-permission="ancientBook:add">
                            <i class="icon-plus"></i> 新增古籍
                        </a>
                    </div>
                </div>
                
                <div class="content-body">
                    <!-- 搜索和筛选 -->
                    <div class="card mb-3">
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/ancientBook/list" method="get" class="search-form">
                                <div class="form-row">
                                    <div class="form-group col-md-3">
                                        <label for="bookName">古籍名称</label>
                                        <input type="text" class="form-control" id="bookName" name="bookName" placeholder="请输入古籍名称" value="${param.bookName}">
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label for="author">作者</label>
                                        <input type="text" class="form-control" id="author" name="author" placeholder="请输入作者" value="${param.author}">
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label for="category">分类</label>
                                        <select class="form-control" id="category" name="category">
                                            <option value="">全部</option>
                                            <option value="经部" ${param.category == '经部' ? 'selected' : ''}>经部</option>
                                            <option value="史部" ${param.category == '史部' ? 'selected' : ''}>史部</option>
                                            <option value="子部" ${param.category == '子部' ? 'selected' : ''}>子部</option>
                                            <option value="集部" ${param.category == '集部' ? 'selected' : ''}>集部</option>
                                        </select>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label for="digitizationStatus">数字化状态</label>
                                        <select class="form-control" id="digitizationStatus" name="digitizationStatus">
                                            <option value="">全部</option>
                                            <option value="NOT_STARTED" ${param.digitizationStatus == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>
                                            <option value="IN_PROGRESS" ${param.digitizationStatus == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                                            <option value="COMPLETED" ${param.digitizationStatus == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group col-md-4">
                                        <label for="preservationCondition">保存状况</label>
                                        <select class="form-control" id="preservationCondition" name="preservationCondition">
                                            <option value="">全部</option>
                                            <option value="EXCELLENT" ${param.preservationCondition == 'EXCELLENT' ? 'selected' : ''}>完好</option>
                                            <option value="GOOD" ${param.preservationCondition == 'GOOD' ? 'selected' : ''}>良好</option>
                                            <option value="FAIR" ${param.preservationCondition == 'FAIR' ? 'selected' : ''}>一般</option>
                                            <option value="POOR" ${param.preservationCondition == 'POOR' ? 'selected' : ''}>较差</option>
                                        </select>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <label for="collectionDateStart">收藏日期起</label>
                                        <input type="date" class="form-control" id="collectionDateStart" name="collectionDateStart" value="${param.collectionDateStart}">
                                    </div>
                                    <div class="form-group col-md-4">
                                        <label for="collectionDateEnd">收藏日期止</label>
                                        <input type="date" class="form-control" id="collectionDateEnd" name="collectionDateEnd" value="${param.collectionDateEnd}">
                                    </div>
                                </div>
                                <div class="form-actions">
                                    <button type="submit" class="btn btn-primary">搜索</button>
                                    <button type="reset" class="btn btn-secondary">重置</button>
                                </div>
                            </form>
                        </div>
                    </div>
                    
                    <!-- 古籍列表 -->
                    <div class="card">
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>序号</th>
                                            <th>古籍名称</th>
                                            <th>作者</th>
                                            <th>年代</th>
                                            <th>分类</th>
                                            <th>收藏编号</th>
                                            <th>保存状况</th>
                                            <th>数字化状态</th>
                                            <th>收藏日期</th>
                                            <th>操作</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:if test="${empty pageInfo.list}">
                                            <tr>
                                                <td colspan="10" class="text-center">暂无数据</td>
                                            </tr>
                                        </c:if>
                                        <c:forEach items="${pageInfo.list}" var="book" varStatus="status">
                                            <tr>
                                                <td>${status.count + (pageInfo.pageNum - 1) * pageInfo.pageSize}</td>
                                                <td>${book.bookName}</td>
                                                <td>${book.author}</td>
                                                <td>${book.era}</td>
                                                <td>
                                                    <span class="badge badge-${book.category == '经部' ? 'primary' : book.category == '史部' ? 'success' : book.category == '子部' ? 'warning' : 'info'}">
                                                        ${book.category}
                                                    </span>
                                                </td>
                                                <td>${book.collectionCode}</td>
                                                <td>
                                                    <span class="badge badge-${book.preservationCondition == 'EXCELLENT' ? 'success' : book.preservationCondition == 'GOOD' ? 'primary' : book.preservationCondition == 'FAIR' ? 'warning' : 'danger'}">
                                                        <c:choose>
                                                            <c:when test="${book.preservationCondition == 'EXCELLENT'}">完好</c:when>
                                                            <c:when test="${book.preservationCondition == 'GOOD'}">良好</c:when>
                                                            <c:when test="${book.preservationCondition == 'FAIR'}">一般</c:when>
                                                            <c:when test="${book.preservationCondition == 'POOR'}">较差</c:when>
                                                        </c:choose>
                                                    </span>
                                                </td>
                                                <td>
                                                    <span class="badge badge-${book.digitizationStatus == 'COMPLETED' ? 'success' : book.digitizationStatus == 'IN_PROGRESS' ? 'warning' : 'secondary'}">
                                                        <c:choose>
                                                            <c:when test="${book.digitizationStatus == 'NOT_STARTED'}">未开始</c:when>
                                                            <c:when test="${book.digitizationStatus == 'IN_PROGRESS'}">进行中</c:when>
                                                            <c:when test="${book.digitizationStatus == 'COMPLETED'}">已完成</c:when>
                                                        </c:choose>
                                                    </span>
                                                </td>
                                                <td>${book.collectionDate}</td>
                                                <td>
                                                    <div class="action-buttons">
                                                        <a href="${pageContext.request.contextPath}/ancientBook/detail/${book.id}" class="btn btn-info btn-sm" title="查看详情">
                                                            <i class="icon-eye"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/ancientBook/edit/${book.id}" class="btn btn-primary btn-sm" title="编辑" data-permission="ancientBook:edit">
                                                            <i class="icon-edit"></i>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/ancientBook/delete/${book.id}" class="btn btn-danger btn-sm delete-btn" title="删除" data-permission="ancientBook:delete">
                                                            <i class="icon-trash"></i>
                                                        </a>
                                                        <c:if test="${book.digitizationStatus != 'COMPLETED'}">
                                                            <a href="${pageContext.request.contextPath}/digitizationTask/add?bookId=${book.id}" class="btn btn-warning btn-sm" title="创建数字化任务" data-permission="digitizationTask:add">
                                                                <i class="icon-plus"></i>
                                                            </a>
                                                        </c:if>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                            
                            <!-- 分页 -->
                            <div class="pagination-container">
                                <nav aria-label="Page navigation">
                                    <ul class="pagination">
                                        <li class="page-item ${pageInfo.hasPreviousPage ? '' : 'disabled'}">
                                            <a class="page-link" href="${pageContext.request.contextPath}/ancientBook/list?pageNum=${pageInfo.prePage}&${request.queryString}" aria-label="Previous">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                        <c:forEach begin="${pageInfo.navigateFirstPage}" end="${pageInfo.navigateLastPage}" var="pageNum">
                                            <li class="page-item ${pageNum == pageInfo.pageNum ? 'active' : ''}">
                                                <a class="page-link" href="${pageContext.request.contextPath}/ancientBook/list?pageNum=${pageNum}&${request.queryString}">${pageNum}</a>
                                            </li>
                                        </c:forEach>
                                        <li class="page-item ${pageInfo.hasNextPage ? '' : 'disabled'}">
                                            <a class="page-link" href="${pageContext.request.contextPath}/ancientBook/list?pageNum=${pageInfo.nextPage}&${request.queryString}" aria-label="Next">
                                                <span aria-hidden="true">&raquo;</span>
                                            </a>
                                        </li>
                                    </ul>
                                </nav>
                                <div class="pagination-info">
                                    显示 ${pageInfo.startRow}-${pageInfo.endRow} 条，共 ${pageInfo.total} 条
                                </div>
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