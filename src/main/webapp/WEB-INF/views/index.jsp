<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>培训需求管理系统 - 首页</title>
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
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .menu-item {
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .menu-item h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .menu-item p {
            color: #666;
            margin-bottom: 20px;
        }

        .menu-item a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: #fff;
            text-decoration: none;
            border-radius: 3px;
        }

        .menu-item a:hover {
            background-color: #45a049;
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
        <h2>系统功能</h2>
        <div class="menu-grid">
            <div class="menu-item">
                <h3>个人需求申报</h3>
                <p>员工根据岗位要求和个人发展提出培训需求</p>
                <a href="personalDemand.action">进入</a>
            </div>

            <div class="menu-item">
                <h3>需求调研</h3>
                <p>面向各部门收集培训需求，支持在线问卷形式</p>
                <a href="survey.action">进入</a>
            </div>

            <div class="menu-item">
                <h3>需求分析</h3>
                <p>系统自动统计需求数据，生成需求分析报告</p>
                <a href="demandAnalysis.action">进入</a>
            </div>

            <div class="menu-item">
                <h3>需求审批</h3>
                <p>HR部门审核培训需求的合理性和必要性</p>
                <a href="demandApproval.action">进入</a>
            </div>
        </div>
    </div>
</body>
</html>
