<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>培训需求管理系统 - 需求审批</title>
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
            max-width: 1000px;
            margin: 0 auto;
        }

        .approval-section {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .approval-section h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .demand-item {
            border: 1px solid #ddd;
            border-radius: 3px;
            padding: 15px;
            margin-bottom: 15px;
        }

        .demand-item h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .demand-item .demand-info {
            display: flex;
            flex-wrap: wrap;
            margin-bottom: 10px;
        }

        .demand-item .demand-info .info-item {
            margin-right: 20px;
            margin-bottom: 5px;
            color: #666;
        }

        .demand-item .demand-info .info-item label {
            font-weight: bold;
            margin-right: 5px;
        }

        .demand-item .demand-content {
            margin-bottom: 10px;
        }

        .demand-item .demand-content label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        .demand-item .demand-content p {
            color: #666;
            margin: 0;
            padding: 5px;
            background-color: #f9f9f9;
            border-radius: 3px;
        }

        .demand-item .approval-form {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #ddd;
        }

        .demand-item .approval-form .form-group {
            margin-bottom: 10px;
        }

        .demand-item .approval-form .form-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        .demand-item .approval-form .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
            resize: vertical;
            height: 80px;
        }

        .demand-item .approval-form .form-group textarea:focus {
            outline: none;
            border-color: #4CAF50;
        }

        .demand-item .approval-form .approval-buttons {
            display: flex;
            gap: 10px;
        }

        .demand-item .approval-form .approval-buttons .approve-btn,
        .demand-item .approval-form .approval-buttons .reject-btn {
            padding: 8px 15px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-size: 14px;
        }

        .demand-item .approval-form .approval-buttons .approve-btn {
            background-color: #4CAF50;
            color: #fff;
        }

        .demand-item .approval-form .approval-buttons .approve-btn:hover {
            background-color: #45a049;
        }

        .demand-item .approval-form .approval-buttons .reject-btn {
            background-color: #f44336;
            color: #fff;
        }

        .demand-item .approval-form .approval-buttons .reject-btn:hover {
            background-color: #da190b;
        }

        .demand-item .status {
            display: inline-block;
            padding: 2px 5px;
            border-radius: 3px;
            font-size: 12px;
            margin-bottom: 10px;
        }

        .demand-item .status.pending {
            background-color: #ffc107;
            color: #fff;
        }

        .demand-item .status.approved {
            background-color: #4CAF50;
            color: #fff;
        }

        .demand-item .status.rejected {
            background-color: #f44336;
            color: #fff;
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

        <div class="approval-section">
            <h2>待审批的培训需求</h2>
            <s:if test="pendingDemandList == null || pendingDemandList.isEmpty()">
                <p>暂无待审批的培训需求</p>
            </s:if>
            <s:else>
                <s:iterator value="pendingDemandList" var="demand">
                    <div class="demand-item">
                        <span class="status pending">待审批</span>
                        <h3>需求ID：<s:property value="id" /></h3>
                        
                        <div class="demand-info">
                            <div class="info-item">
                                <label>需求类型：</label>
                                <s:property value="demandType" />
                            </div>
                            <div class="info-item">
                                <label>部门：</label>
                                <s:property value="department" />
                            </div>
                            <div class="info-item">
                                <label>员工姓名：</label>
                                <s:property value="employeeName" />
                            </div>
                            <div class="info-item">
                                <label>员工ID：</label>
                                <s:property value="employeeId" />
                            </div>
                            <div class="info-item">
                                <label>提交时间：</label>
                                <s:property value="proposedTime" />
                            </div>
                        </div>

                        <div class="demand-content">
                            <label>培训主题：</label>
                            <p><s:property value="trainingTopic" /></p>
                        </div>

                        <div class="demand-content">
                            <label>培训内容：</label>
                            <p><s:property value="trainingContent" /></p>
                        </div>

                        <div class="demand-content">
                            <label>培训目的：</label>
                            <p><s:property value="trainingPurpose" /></p>
                        </div>

                        <div class="demand-content">
                            <label>预期效果：</label>
                            <p><s:property value="expectedEffect" /></p>
                        </div>

                        <div class="approval-form">
                            <s:form action="approveDemand" method="post">
                                <s:hidden name="demandId" value="%{id}" />
                                
                                <div class="form-group">
                                    <label for="approvalComment">审批意见：</label>
                                    <s:textarea name="approvalComment" id="approvalComment" placeholder="请输入审批意见" />
                                </div>

                                <div class="approval-buttons">
                                    <s:submit name="approve" value="批准" class="approve-btn" />
                                    <s:submit name="reject" value="拒绝" class="reject-btn" />
                                </div>
                            </s:form>
                        </div>
                    </div>
                </s:iterator>
            </s:else>
        </div>

        <div class="approval-section">
            <h2>已审批的培训需求</h2>
            <s:if test="approvedDemandList == null || approvedDemandList.isEmpty()">
                <p>暂无已审批的培训需求</p>
            </s:if>
            <s:else>
                <s:iterator value="approvedDemandList" var="demand">
                    <div class="demand-item">
                        <span class="status <s:property value="status" />" ><s:property value="status" /></span>
                        <h3>需求ID：<s:property value="id" /></h3>
                        
                        <div class="demand-info">
                            <div class="info-item">
                                <label>需求类型：</label>
                                <s:property value="demandType" />
                            </div>
                            <div class="info-item">
                                <label>部门：</label>
                                <s:property value="department" />
                            </div>
                            <div class="info-item">
                                <label>员工姓名：</label>
                                <s:property value="employeeName" />
                            </div>
                            <div class="info-item">
                                <label>员工ID：</label>
                                <s:property value="employeeId" />
                            </div>
                            <div class="info-item">
                                <label>提交时间：</label>
                                <s:property value="proposedTime" />
                            </div>
                            <div class="info-item">
                                <label>审批时间：</label>
                                <s:property value="approvedTime" />
                            </div>
                        </div>

                        <div class="demand-content">
                            <label>培训主题：</label>
                            <p><s:property value="trainingTopic" /></p>
                        </div>

                        <div class="demand-content">
                            <label>审批意见：</label>
                            <p><s:property value="approvalComment" /></p>
                        </div>
                    </div>
                </s:iterator>
            </s:else>
        </div>
    </div>
</body>
</html>
