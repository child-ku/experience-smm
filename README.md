# 危化品管理系统

## 项目介绍
危化品管理系统是一个用于管理危险化学品的企业级应用系统，提供危化品档案管理、采购管理、库存管理等功能。

## 功能模块

### 1. 危化品档案库
- 化学品信息库：包含CAS号、中文名称、英文名称、分子式、危险性分类等
- 安全技术说明书：在线存储和管理MSDS文件，支持多版本更新
- 存储要求：记录每种危化品的存储条件（温度、湿度、通风等特殊要求）
- 应急处理预案：针对不同危化品的泄漏、火灾等应急处理方案

### 2. 采购与入库管理
- 采购审批：实验人员提交采购申请，实验室安全员、负责人多级审批
- 供应商管理：合格供应商档案，采购记录追溯
- 入库验收：到货验收、信息核对、二维码标签生成
- 库存预警：库存下限预警、临期预警（有效期管理）

## 技术栈

- **后端技术**：Spring Boot 2.7.0、Spring 5.3.20、Struts 2.5.30、Shiro 1.9.1、Hibernate 5.6.10.Final
- **前端技术**：JSP、JSTL、JavaScript、CSS
- **数据库**：MySQL 8.0.30
- **构建工具**：Maven
- **JDK版本**：JDK 1.8

## 项目结构

```
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── hazard/
│   │   │           ├── config/          # 配置类
│   │   │           ├── controller/       # 控制器
│   │   │           ├── entity/            # 实体类
│   │   │           ├── repository/        # 数据访问层
│   │   │           ├── service/           # 服务层
│   │   │           │   └── impl/         # 服务实现类
│   │   │           └── Application.java   # 主类
│   │   ├── resources/
│   │   │   ├── application.properties     # 应用配置
│   │   │   └── init.sql                   # 数据库初始化脚本
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           └── views/                  # JSP视图文件
│   │               ├── chemical/           # 危化品管理相关视图
│   │               ├── login.jsp           # 登录页面
│   │               ├── index.jsp           # 首页
│   │               └── unauthorized.jsp    # 未授权页面
│   └── test/                                # 测试代码
├── pom.xml                                   # Maven配置文件
└── README.md                                 # 项目说明文档
```

## 环境要求

- JDK 1.8
- MySQL 8.0.30
- Maven 3.6.0 或更高版本

## 安装和运行

### 1. 环境准备
- 安装 JDK 1.8
- 安装 MySQL 8.0.30
- 安装 Maven

### 2. 数据库配置
1. 创建数据库：`CREATE DATABASE essm-11 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;`
2. 执行数据库初始化脚本：`src/main/resources/init.sql`

### 3. 项目配置
1. 修改 `src/main/resources/application.properties` 中的数据库连接配置：
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/essm-11?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
   spring.datasource.username=root
   spring.datasource.password=root
   ```

### 4. 运行项目
1. 使用 Maven 构建项目：`mvn clean install`
2. 运行项目：`mvn spring-boot:run`
3. 访问系统：打开浏览器访问 `http://localhost:8080/hazard`

### 5. 登录系统
- 管理员账号：`admin`
- 密码：`admin`

## 功能使用说明

### 1. 危化品管理
- **危化品列表**：查看所有危化品信息
- **添加危化品**：录入新的危化品信息
- **编辑危化品**：修改危化品信息
- **删除危化品**：删除不需要的危化品信息
- **查看危化品**：查看危化品的详细信息

### 2. 采购管理
- **采购申请**：提交危化品采购申请
- **采购审批**：安全员和负责人审批采购申请
- **采购记录**：查看所有采购记录

### 3. 库存管理
- **库存列表**：查看所有危化品的库存信息
- **入库管理**：危化品入库操作
- **出库管理**：危化品出库操作
- **库存预警**：查看库存下限预警和临期预警信息

### 4. 供应商管理
- **供应商列表**：查看所有合格供应商信息
- **添加供应商**：录入新的供应商信息
- **编辑供应商**：修改供应商信息
- **删除供应商**：删除不需要的供应商信息

## 开发说明

### 1. 代码结构
- 控制器层：处理HTTP请求，调用服务层方法
- 服务层：实现业务逻辑，调用数据访问层方法
- 数据访问层：与数据库交互，执行CRUD操作
- 实体类：映射数据库表结构

### 2. 技术规范
- 遵循Spring Boot开发规范
- 使用RESTful API设计风格
- 数据库操作使用JPA和Hibernate
- 前端页面使用JSP和JSTL

### 3. 扩展开发
- 可以根据需要添加新的功能模块
- 可以扩展现有的功能，如添加新的字段、新的业务逻辑等
- 可以集成其他系统，如ERP系统、OA系统等

## 注意事项

1. **数据安全**：危化品信息属于敏感数据，需要加强数据安全保护
2. **权限管理**：不同用户角色有不同的操作权限，需要严格控制
3. **数据备份**：定期备份数据库，防止数据丢失
4. **系统维护**：定期进行系统维护，确保系统稳定运行

## 联系方式

如有问题或建议，请联系：
- 邮箱：admin@example.com
- 电话：13800138000
