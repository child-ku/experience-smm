<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑需求调研 - 企业培训管理系统</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar-brand {
            font-weight: bold;
        }
        .card {
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
        }
        .card-header {
            background-color: #0d6efd;
            color: white;
            border-radius: 10px 10px 0 0 !important;
        }
        .btn-primary {
            background-color: #0d6efd;
            border-color: #0d6efd;
        }
        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        }
        .question-item {
            border: 1px solid #e9ecef;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 15px;
            background-color: #f8f9fa;
        }
        .question-type {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="../../index.jsp">企业培训管理系统</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="../../index.jsp"><i class="bi bi-house-door"></i> 首页</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../user/list"><i class="bi bi-people"></i> 用户管理</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="list"><i class="bi bi-clipboard-data"></i> 需求调研</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../requirement/list"><i class="bi bi-list-check"></i> 需求申报</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../analysis/list"><i class="bi bi-graph-up"></i> 需求分析</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../approval/list"><i class="bi bi-check-circle"></i> 需求审批</a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle"></i> 当前用户
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#"><i class="bi bi-person"></i> 个人信息</a></li>
                            <li><a class="dropdown-item" href="#"><i class="bi bi-gear"></i> 系统设置</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#"><i class="bi bi-box-arrow-right"></i> 退出登录</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 主要内容 -->
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="bi bi-pencil"></i> 编辑需求调研</h5>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                <i class="bi bi-exclamation-triangle"></i> ${error}
                            </div>
                        </c:if>
                        
                        <form action="edit" method="post">
                            <input type="hidden" name="id" value="${survey.id}">
                            
                            <div class="row">
                                <div class="col-md-8">
                                    <div class="mb-3">
                                        <label for="title" class="form-label">调研标题 <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" id="title" name="title" value="${survey.title}" required>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="mb-3">
                                        <label for="status" class="form-label">状态</label>
                                        <select class="form-select" id="status" name="status">
                                            <option value="draft" ${survey.status == 'draft' ? 'selected' : ''}>草稿</option>
                                            <option value="active" ${survey.status == 'active' ? 'selected' : ''}>进行中</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="description" class="form-label">调研描述</label>
                                <textarea class="form-control" id="description" name="description" rows="3">${survey.description}</textarea>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label for="startDate" class="form-label">开始时间 <span class="text-danger">*</span></label>
                                        <input type="date" class="form-control" id="startDate" name="startDate" value="<fmt:formatDate value="${survey.startDate}" pattern="yyyy-MM-dd" />" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label for="endDate" class="form-label">结束时间 <span class="text-danger">*</span></label>
                                        <input type="date" class="form-control" id="endDate" name="endDate" value="<fmt:formatDate value="${survey.endDate}" pattern="yyyy-MM-dd" />" required>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">调研问题</label>
                                <div id="questions-container">
                                    <!-- 问题将通过JavaScript动态加载 -->
                                </div>
                                <button type="button" class="btn btn-outline-primary" id="add-question-btn">
                                    <i class="bi bi-plus-circle"></i> 添加问题
                                </button>
                            </div>
                            
                            <div class="d-flex justify-content-between">
                                <a href="list" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> 返回列表</a>
                                <button type="submit" class="btn btn-primary"><i class="bi bi-check-circle"></i> 保存</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            let questionCount = 0;
            
            // 从后端加载的问题数据
            const surveyQuestions = [
                <c:forEach items="${survey.questions}" var="question" varStatus="status">
                    {
                        id: ${question.id},
                        type: '${question.type}',
                        content: '${question.content}',
                        required: ${question.required},
                        options: [
                            <c:forEach items="${question.options}" var="option" varStatus="optionStatus">
                                '${option}'<c:if test="${not optionStatus.last}">,</c:if>
                            </c:forEach>
                        ],
                        minRating: ${question.minRating},
                        maxRating: ${question.maxRating}
                    }<c:if test="${not status.last}">,</c:if>
                </c:forEach>
            ];
            
            // 添加问题按钮点击事件
            document.getElementById('add-question-btn').addEventListener('click', function() {
                addQuestion();
            });
            
            // 初始加载已有问题
            surveyQuestions.forEach(function(question) {
                addQuestion(question);
            });
            
            // 如果没有问题，添加一个空问题
            if (surveyQuestions.length === 0) {
                addQuestion();
            }
            
            function addQuestion(questionData) {
                questionCount++;
                const questionId = 'question-' + questionCount;
                const isEdit = questionData !== undefined;
                
                const questionHtml = `
                    <div class="question-item" id="${questionId}">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h6>问题 ${questionCount}</h6>
                            <button type="button" class="btn btn-sm btn-outline-danger remove-question-btn" data-target="${questionId}">
                                <i class="bi bi-trash"></i> 删除
                            </button>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">问题类型</label>
                            <select class="form-select question-type" name="questionType${questionCount}">
                                <option value="text" ${isEdit && questionData.type == 'text' ? 'selected' : ''}>文本输入</option>
                                <option value="single_choice" ${isEdit && questionData.type == 'single_choice' ? 'selected' : ''}>单选题</option>
                                <option value="multiple_choice" ${isEdit && questionData.type == 'multiple_choice' ? 'selected' : ''}>多选题</option>
                                <option value="rating" ${isEdit && questionData.type == 'rating' ? 'selected' : ''}>评分题</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">问题内容 <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="questionContent${questionCount}" value="${isEdit ? questionData.content : ''}" required>
                        </div>
                        
                        <div class="question-options" style="display: ${isEdit && (questionData.type == 'single_choice' || questionData.type == 'multiple_choice') ? 'block' : 'none'};">
                            <div class="mb-3">
                                <label class="form-label">选项（每行一个）</label>
                                <textarea class="form-control" name="questionOptions${questionCount}" rows="3">${isEdit && questionData.options ? questionData.options.join('\\n') : ''}</textarea>
                            </div>
                        </div>
                        
                        <div class="question-rating" style="display: ${isEdit && questionData.type == 'rating' ? 'block' : 'none'};">
                            <div class="mb-3">
                                <label class="form-label">评分范围</label>
                                <div class="row">
                                    <div class="col-md-6">
                                        <input type="number" class="form-control" name="ratingMin${questionCount}" value="${isEdit && questionData.minRating ? questionData.minRating : 1}" min="1">
                                    </div>
                                    <div class="col-md-6">
                                        <input type="number" class="form-control" name="ratingMax${questionCount}" value="${isEdit && questionData.maxRating ? questionData.maxRating : 5}" min="1">
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" name="questionRequired${questionCount}" id="required${questionCount}" ${isEdit && questionData.required ? 'checked' : ''}>
                                <label class="form-check-label" for="required${questionCount}">
                                    必填
                                </label>
                            </div>
                        </div>
                        
                        ${isEdit ? `<input type="hidden" name="questionId${questionCount}" value="${questionData.id}">` : ''}
                    </div>
                `;
                
                document.getElementById('questions-container').insertAdjacentHTML('beforeend', questionHtml);
                
                // 为新添加的问题绑定事件
                const newQuestion = document.getElementById(questionId);
                const questionType = newQuestion.querySelector('.question-type');
                const questionOptions = newQuestion.querySelector('.question-options');
                const questionRating = newQuestion.querySelector('.question-rating');
                const removeBtn = newQuestion.querySelector('.remove-question-btn');
                
                // 问题类型改变事件
                questionType.addEventListener('change', function() {
                    const type = this.value;
                    
                    // 隐藏所有选项区域
                    questionOptions.style.display = 'none';
                    questionRating.style.display = 'none';
                    
                    // 根据类型显示相应区域
                    if (type === 'single_choice' || type === 'multiple_choice') {
                        questionOptions.style.display = 'block';
                    } else if (type === 'rating') {
                        questionRating.style.display = 'block';
                    }
                });
                
                // 删除问题按钮点击事件
                removeBtn.addEventListener('click', function() {
                    const targetId = this.getAttribute('data-target');
                    document.getElementById(targetId).remove();
                });
            }
        });
    </script>
</body>
</html>