<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>培训需求管理系统 - 个人需求申报</title>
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
            <h2>个人需求申报</h2>
            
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

            <s:form action="submitPersonalDemand" method="post">
                <div class="form-group">
                    <label for="employeeName">员工姓名：</label>
                    <s:textfield name="employeeName" id="employeeName" placeholder="请输入员工姓名" required="true" />
                </div>

                <div class="form-group">
                    <label for="employeeId">员工ID：</label>
                    <s:textfield name="employeeId" id="employeeId" placeholder="请输入员工ID" required="true" />
                </div>

                <div class="form-group">
                    <label for="department">所在部门：</label>
                    <s:select name="department" id="department" required="true">
                        <s:option value="技术部">技术部</s:option>
                        <s:option value="市场部">市场部</s:option>
                        <s:option value="销售部">销售部</s:option>
                        <s:option value="人力资源部">人力资源部</s:option>
                        <s:option value="财务部">财务部</s:option>
                    </s:select>
                </div>

                <div class="form-group">
                    <label for="trainingTopic">培训主题：</label>
                    <s:textfield name="trainingTopic" id="trainingTopic" placeholder="请输入培训主题" required="true" />
                </div>

                <div class="form-group">
                    <label for="trainingContent">培训内容：</label>
                    <s:textarea name="trainingContent" id="trainingContent" placeholder="请输入培训内容" required="true" />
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
                    <s:submit value="提交需求" class="submit-btn" />
                </div>
            </s:form>
        </div>
    </div>
</body>
</html>
