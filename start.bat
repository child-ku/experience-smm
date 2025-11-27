@echo off
title 合同管理系统启动脚本

REM 检查Java是否安装
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Java环境，请先安装JDK 1.8或更高版本
    pause
    exit /b 1
)

REM 检查Maven是否安装
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到Maven环境，请先安装Maven 3.6或更高版本
    pause
    exit /b 1
)

REM 编译项目
echo 正在编译项目...
mvn clean package -DskipTests
if %errorlevel% neq 0 (
    echo 错误: 项目编译失败
    pause
    exit /b 1
)

REM 启动项目
echo 正在启动项目...
java -jar target/experience-smm-1.0.0.jar

pause