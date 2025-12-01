# 危化品管理系统

## 项目简介
本项目是一个基于Spring MVC + MyBatis的危化品管理系统，实现了危化品信息管理、供应商管理、采购申请管理和库存管理等功能。

## 功能模块

### 1. 系统登录
- 用户登录功能，支持不同角色（普通用户、管理员）
- 登录状态验证

### 2. 危化品管理
- 危化品信息的增删改查
- 支持CAS号、中文名称、英文名称等信息的管理
- 包含危险类别、UN编号、包装类别等安全信息

### 3. 供应商管理
- 供应商信息的增删改查
- 包含供应商名称、联系人、联系电话等信息

### 4. 采购申请管理
- 采购申请的提交、审批流程
- 支持选择化学品、供应商、申请数量等
- 审批状态管理（待审批、已批准、已拒绝）

### 5. 库存管理
- 库存信息的增删改查
- 包含批次号、数量、有效期、存储位置等信息
- 库存状态管理（在库、出库、过期）

## 技术栈

- **前端**：JSP、JSTL、CSS、JavaScript
- **后端**：Spring MVC 5.3.23
- **持久层**：MyBatis 3.5.10
- **数据库**：MySQL 8.0
- **构建工具**：Maven 3.6.3
- **服务器**：Tomcat 9.0

## 项目结构

```
chemical-management/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── hazardous/
│   │   │           └── chemical/
│   │   │               ├── controller/   # 控制器
│   │   │               ├── entity/       # 实体类
│   │   │               ├── mapper/       # Mapper接口
│   │   │               └── service/      # 服务层
│   │   ├── resources/
│   │   │   ├── mapper/                 # Mapper XML文件
│   │   │   ├── applicationContext.xml  # Spring配置
│   │   │   ├── spring-mvc.xml          # Spring MVC配置
│   │   │   ├── database.properties     # 数据库配置
│   │   │   ├── log4j.properties        # 日志配置
│   │   │   └── schema.sql              # 数据库初始化脚本
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── views/              # JSP视图文件
│   │       │   └── web.xml             # Web配置
│   │       └── index.jsp               # 首页
│   └── test/                           # 测试代码
├── pom.xml                              # Maven配置
└── README.md                            # 项目说明
```

## 安装和使用

### 1. 环境准备
- JDK 8+ 
- Maven 3.6+ 
- MySQL 8.0+ 
- Tomcat 9.0+ 

### 2. 数据库配置
1. 创建数据库：`chemical_management`
2. 执行初始化脚本：`src/main/resources/schema.sql`
3. 修改数据库配置文件：`src/main/resources/database.properties`

### 3. 项目构建
```bash
mvn clean install
```

### 4. 部署运行
1. 将生成的war包部署到Tomcat服务器
2. 启动Tomcat服务器
3. 访问地址：`http://localhost:8080/chemical-management/`

### 5. 登录系统
- 管理员账号：admin / admin123
- 普通用户账号：user1 / user123

## 开发说明

### 1. 添加新功能模块
1. 创建实体类（entity）
2. 创建Mapper接口和XML文件
3. 创建Service接口和实现类
4. 创建Controller类
5. 创建JSP视图文件

### 2. 配置文件说明
- `applicationContext.xml`：Spring核心配置
- `spring-mvc.xml`：Spring MVC配置
- `database.properties`：数据库连接配置
- `log4j.properties`：日志配置

## 许可证

MIT License
