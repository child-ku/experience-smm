<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>培训需求管理系统 - 需求分析</title>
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

        .stats-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .stat-card {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 23%;
            margin-bottom: 20px;
        }

        .stat-card h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .stat-card .value {
            font-size: 24px;
            font-weight: bold;
            color: #4CAF50;
        }

        .analysis-section {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .analysis-section h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .analysis-table {
            width: 100%;
            border-collapse: collapse;
        }

        .analysis-table th,
        .analysis-table td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .analysis-table th {
            background-color: #f2f2f2;
            color: #333;
            font-weight: bold;
        }

        .analysis-table tr:hover {
            background-color: #f5f5f5;
        }

        .chart-container {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            height: 400px;
        }

        .chart-container h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .report-btn {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: #fff;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-size: 16px;
            margin-bottom: 20px;
        }

        .report-btn:hover {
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

        <s:form action="generateAnalysisReport" method="post">
            <s:submit value="生成需求分析报告" class="report-btn" />
        </s:form>

        <div class="stats-container">
            <div class="stat-card">
                <h3>总需求数</h3>
                <div class="value"><s:property value="totalDemandCount" default="0" /></div>
            </div>

            <div class="stat-card">
                <h3>已批准</h3>
                <div class="value"><s:property value="approvedDemandCount" default="0" /></div>
            </div>

            <div class="stat-card">
                <h3>已拒绝</h3>
                <div class="value"><s:property value="rejectedDemandCount" default="0" /></div>
            </div>

            <div class="stat-card">
                <h3>待审批</h3>
                <div class="value"><s:property value="pendingDemandCount" default="0" /></div>
            </div>
        </div>

        <div class="analysis-section">
            <h2>部门需求分布</h2>
            <table class="analysis-table">
                <thead>
                    <tr>
                        <th>部门名称</th>
                        <th>需求数量</th>
                        <th>已批准</th>
                        <th>待审批</th>
                        <th>已拒绝</th>
                    </tr>
                </thead>
                <tbody>
                    <s:if test="departmentAnalysisList == null || departmentAnalysisList.isEmpty()">
                        <tr>
                            <td colspan="5">暂无部门需求数据</td>
                        </tr>
                    </s:if>
                    <s:else>
                        <s:iterator value="departmentAnalysisList" var="analysis">
                            <tr>
                                <td><s:property value="department" /></td>
                                <td><s:property value="totalCount" /></td>
                                <td><s:property value="approvedCount" /></td>
                                <td><s:property value="pendingCount" /></td>
                                <td><s:property value="rejectedCount" /></td>
                            </tr>
                        </s:iterator>
                    </s:else>
                </tbody>
            </table>
        </div>

        <div class="analysis-section">
            <h2>培训主题需求排名</h2>
            <table class="analysis-table">
                <thead>
                    <tr>
                        <th>排名</th>
                        <th>培训主题</th>
                        <th>需求数量</th>
                        <th>占比</th>
                    </tr>
                </thead>
                <tbody>
                    <s:if test="topicAnalysisList == null || topicAnalysisList.isEmpty()">
                        <tr>
                            <td colspan="4">暂无培训主题需求数据</td>
                        </tr>
                    </s:if>
                    <s:else>
                        <s:iterator value="topicAnalysisList" var="analysis" status="status">
                            <tr>
                                <td><s:property value="#status.index + 1" /></td>
                                <td><s:property value="topic" /></td>
                                <td><s:property value="count" /></td>
                                <td><s:property value="percentage" />%</td>
                            </tr>
                        </s:iterator>
                    </s:else>
                </tbody>
            </table>
        </div>

        <div class="chart-container">
            <h2>需求趋势图表</h2>
            <!-- 这里可以添加图表库，如Chart.js或ECharts -->
            <p>需求趋势图表将在这里显示</p>
        </div>
    </div>
</body>
</html>
