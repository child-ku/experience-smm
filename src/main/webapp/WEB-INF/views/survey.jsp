<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>培训需求管理系统 - 需求调研</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
        }

        .header {
            background-color: #4CAF50;
            color: #fff;
            padding: 15px;
            text-align: center;
        }

        .header h1 {
            margin: 0;
            font-size: 24px;
        }

        .nav {
            background-color: #333;
            overflow: hidden;
        }

        .nav a {
            float: left;
            display: block;
            color: #f2f2f2;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
        }

        .nav a:hover {
            background-color: #ddd;
            color: #333;
        }

        .container {
            padding: 20px;
            max-width: 800px;
            margin: 0 auto;
        }

        .form-container {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .form-container h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: bold;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
        }

        .form-group textarea {
            height: 100px;
            resize: vertical;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #4CAF50;
        }

        .submit-btn {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-size: 16px;
        }

        .submit-btn:hover {
            background-color: #45a049;
        }

        .success-message {
            color: #4CAF50;
            text-align: center;
            margin-bottom: 15px;
        }

        .error-message {
            color: #f44336;
            text-align: center;
            margin-bottom: 15px;
        }

        .survey-list {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .survey-list h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .survey-item {
            border: 1px solid #ddd;
            border-radius: 3px;
            padding: 15px;
            margin-bottom: 10px;
        }

        .survey-item h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .survey-item p {
            color: #666;
            margin-bottom: 5px;
        }

        .survey-item .status {
            display: inline-block;
            padding: 2px 5px;
            border-radius: 3px;
            font-size: 12px;
        }

        .survey-item .status.pending {
            background-color: #ffc107;
            color: #fff;
        }

        .survey-item .status.approved {
            background-color: #4CAF50;
            color: #fff;
        }

        .survey-item .status.rejected {
            background-color: #f44336;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>培训需求管理系统</h1>
    </div>

    <div class="nav">
        <a href="index.action">首页</a>
        <a href="personalDemand.action">个人需求申报</a>
        <a href="survey.action">需求调研</a>
        <a href="demandAnalysis.action">需求分析</a>
        <a href="demandApproval.action">需求审批</a>
    </div>

    <div class="container">
        <div class="form-container">
            <h2>需求调研问卷</h2>
            
            <s:if test="hasActionMessages()">
                <div class="success-message">
                    <s:actionmessage />
                </div>
            </s:if>
            
            <s:if test="hasActionErrors()">
                <div class="error-message">
                    <s:actionerror />
                </div>
            </s:if>

            <s:form action="submitSurvey" method="post">
                <div class="form-group">
                    <label for="department">部门名称：</label>
                    <s:select name="department" id="department" required="true">
                        <s:option value="技术部">技术部</s:option>
                        <s:option value="市场部">市场部</s:option>
                        <s:option value="销售部">销售部</s:option>
                        <s:option value="人力资源部">人力资源部</s:option>
                        <s:option value="财务部">财务部</s:option>
                    </s:select>
                </div>

                <div class="form-group">
                    <label for="contactPerson">联系人：</label>
                    <s:textfield name="contactPerson" id="contactPerson" placeholder="请输入联系人姓名" required="true" />
                </div>

                <div class="form-group">
                    <label for="contactPhone">联系电话：</label>
                    <s:textfield name="contactPhone" id="contactPhone" placeholder="请输入联系电话" required="true" />
                </div>

                <div class="form-group">
                    <label for="trainingTopics">培训主题（可多选）：</label>
                    <s:checkboxlist name="trainingTopics" id="trainingTopics" list="{'技术培训','管理培训','市场培训','销售培训','财务培训','人力资源培训'}" required="true" />
                </div>

                <div class="form-group">
                    <label for="trainingContent">培训内容需求：</label>
                    <s:textarea name="trainingContent" id="trainingContent" placeholder="请详细描述培训内容需求" required="true" />
                </div>

                <div class="form-group">
                    <label for="trainingPurpose">培训目的：</label>
                    <s:textarea name="trainingPurpose" id="trainingPurpose" placeholder="请输入培训目的" required="true" />
                </div>

                <div class="form-group">
                    <label for="expectedEffect">预期效果：</label>
                    <s:textarea name="expectedEffect" id="expectedEffect" placeholder="请输入预期效果" required="true" />
                </div>

                <div class="form-group">
                    <label for="suggestedTime">建议培训时间：</label>
                    <s:textfield name="suggestedTime" id="suggestedTime" placeholder="请输入建议培训时间" required="true" />
                </div>

                <div class="form-group">
                    <label for="suggestedLocation">建议培训地点：</label>
                    <s:textfield name="suggestedLocation" id="suggestedLocation" placeholder="请输入建议培训地点" required="true" />
                </div>

                <div class="form-group">
                    <s:submit value="提交问卷" class="submit-btn" />
                </div>
            </s:form>
        </div>

        <div class="survey-list">
            <h2>已提交的调研问卷</h2>
            <s:if test="surveyList == null || surveyList.isEmpty()">
                <p>暂无已提交的调研问卷</p>
            </s:if>
            <s:else>
                <s:iterator value="surveyList" var="survey">
                    <div class="survey-item">
                        <h3>部门：<s:property value="department" /></h3>
                        <p>联系人：<s:property value="contactPerson" /></p>
                        <p>联系电话：<s:property value="contactPhone" /></p>
                        <p>培训主题：<s:property value="trainingTopics" /></p>
                        <p>建议培训时间：<s:property value="suggestedTime" /></p>
                        <p>建议培训地点：<s:property value="suggestedLocation" /></p>
                        <p>状态：<span class="status <s:property value="status" />" ><s:property value="status" /></span></p>
                    </div>
                </s:iterator>
            </s:else>
        </div>
    </div>
</body>
</html>
