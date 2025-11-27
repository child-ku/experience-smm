# 企业固定资产管理系统 (Enterprise Fixed Asset Management System)

## 项目简介
本项目是一个基于 Spring Boot + MyBatis + JSP + MySQL 的企业固定资产管理系统，实现了资产登记、领用申请、审批、发放、归还、维修、报废等全生命周期管理功能。

## 技术栈
- **后端框架**: Spring Boot 2.7.15
- **持久层框架**: MyBatis 3.5.11
- **前端技术**: JSP、JSTL、CSS
- **数据库**: MySQL 8.0
- **安全框架**: Apache Shiro 1.10.1
- **依赖管理**: Maven 3.8.6

## 项目结构
```
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── essm/
│   │   │           ├── controller/      # 控制器层
│   │   │           ├── entity/          # 实体类层
│   │   │           ├── mapper/          # Mapper 接口层
│   │   │           ├── service/         # 服务层接口
│   │   │           │   └── impl/        # 服务层实现
│   │   │           ├── config/          # 配置类
│   │   │           └── ESSMApplication.java # 项目启动类
│   │   ├── resources/
│   │   │   ├── mapper/                 # MyBatis 映射文件
│   │   │   ├── sql/                    # 数据库初始化脚本
│   │   │   ├── application.properties  # 项目配置文件
│   │   │   └── logback-spring.xml      # 日志配置文件
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           └── jsp/                 # JSP 页面
│   └── test/                           # 测试类
├── pom.xml                              # Maven 依赖配置
└── README.md                            # 项目说明文档
```

## 功能模块

### 1. 资产管理
- 资产列表展示（支持按分类、部门、状态筛选）
- 添加新资产
- 编辑资产信息
- 查看资产详情
- 资产状态管理（可用、已领用、维修中、已报废）

### 2. 领用管理
- 领用申请列表展示（支持按状态筛选）
- 提交领用申请
- 审批领用申请（通过/拒绝）
- 发放资产
- 查看领用申请详情

### 3. 用户管理
- 用户登录/退出
- 权限控制（管理员/普通用户）

## 快速开始

### 1. 环境准备
- JDK 1.8 或以上
- MySQL 8.0 或以上
- Maven 3.8.6 或以上

### 2. 数据库配置
1. 创建数据库：`CREATE DATABASE essm DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;`
2. 执行初始化脚本：`src/main/resources/sql/init.sql`

### 3. 项目配置
修改 `src/main/resources/application.properties` 中的数据库连接信息：
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/essm?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
spring.datasource.username=root
spring.datasource.password=your_password
```

### 4. 项目启动
1. 进入项目根目录
2. 执行命令：`mvn spring-boot:run`
3. 访问地址：`http://localhost:8080/login`

### 5. 初始账号
- 管理员账号：`admin` / `123456`
- 普通用户账号：`user1` / `123456`、`user2` / `123456`

## 开发说明

### 1. 实体类
实体类位于 `src/main/java/com/essm/entity/` 目录下，对应数据库中的表：
- `Department`：部门表
- `User`：用户表
- `AssetCategory`：资产分类表
- `Supplier`：供应商表
- `Asset`：资产表
- `UseApplication`：领用申请表
- `AssetHistory`：资产历史记录表

### 2. Mapper 接口
Mapper 接口位于 `src/main/java/com/essm/mapper/` 目录下，对应 MyBatis 映射文件：
- `DepartmentMapper.java` → `departmentMapper.xml`
- `UserMapper.java` → `userMapper.xml`
- `AssetCategoryMapper.java` → `assetCategoryMapper.xml`
- `SupplierMapper.java` → `supplierMapper.xml`
- `AssetMapper.java` → `assetMapper.xml`
- `UseApplicationMapper.java` → `useApplicationMapper.xml`
- `AssetHistoryMapper.java` → `assetHistoryMapper.xml`

### 3. 服务层
服务层接口位于 `src/main/java/com/essm/service/` 目录下，实现类位于 `src/main/java/com/essm/service/impl/` 目录下。

### 4. 控制器层
控制器位于 `src/main/java/com/essm/controller/` 目录下，处理 HTTP 请求并返回 JSP 页面或 JSON 数据。

### 5. JSP 页面
JSP 页面位于 `src/main/webapp/WEB-INF/jsp/` 目录下，分为以下模块：
- 登录页面：`login.jsp`
- 首页：`index.jsp`
- 资产管理：`asset/list.jsp`、`asset/add.jsp`、`asset/edit.jsp`、`asset/detail.jsp`
- 领用管理：`application/list.jsp`、`application/apply.jsp`、`application/detail.jsp`、`application/approve.jsp`、`application/issue.jsp`
- 错误页面：`unauthorized.jsp`

## 许可证
MIT License
