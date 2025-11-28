# ESMM-05 客户关系管理系统

一个基于Spring Boot的客户关系管理系统，提供客户信息管理、联系人管理等功能。

## 功能特性

### 客户信息管理
- **客户建档**：创建新客户，包括基本信息、联系信息、地址信息等
- **客户分类**：按客户等级（VIP、重要、普通）、行业、地区等多维度分类
- **客户查重**：新增客户时自动检测重复客户
- **信息完善度评估**：根据填写字段计算信息完整度
- **客户维护**：编辑、删除、查看客户详细信息

### 联系人管理
- **联系人维护**：为每个客户维护多个联系人信息
- **联系人生日提醒**：自动提醒近期过生日的联系人
- **职位变更记录**：记录联系人的职位变更历史

## 技术栈

- **后端技术**：Spring Boot、Spring MVC、Spring Data JPA、Shiro
- **前端技术**：JSP、JSTL、JavaScript、CSS3
- **数据库**：MySQL
- **构建工具**：Maven
- **安全框架**：Apache Shiro

## 系统要求

- JDK 1.8 或更高版本
- MySQL 5.7 或更高版本
- Maven 3.5 或更高版本

## 快速开始

### 1. 环境准备

确保您的系统已安装以下软件：
- JDK 1.8+
- MySQL 5.7+
- Maven 3.5+

### 2. 数据库配置

1. 创建数据库：
```sql
CREATE DATABASE `essm-05` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 执行初始化脚本：
```bash
mysql -u root -p essm-05 < src/main/resources/init.sql
```

### 3. 项目配置

编辑 `src/main/resources/application.properties` 文件，配置数据库连接：

```properties
# 数据库配置
spring.datasource.url=jdbc:mysql://localhost:3306/essm-05?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
spring.datasource.username=root
spring.datasource.password=root
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA配置
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL57Dialect

# JSP配置
spring.mvc.view.prefix=/WEB-INF/jsp/
spring.mvc.view.suffix=.jsp
spring.mvc.static-path-pattern=/static/**

# Shiro配置
shiro.loginUrl=/login
shiro.successUrl=/index
shiro.unauthorizedUrl=/unauthorized
```

### 4. 构建和运行

```bash
# 构建项目
mvn clean install

# 运行项目
mvn spring-boot:run
```

### 5. 访问系统

打开浏览器访问：http://localhost:8080

**管理员账号**：
- 用户名：admin
- 密码：admin

## 项目结构

```
experience-smm/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/esmm/crm/
│   │   │       ├── controller/     # 控制器层
│   │   │       ├── entity/         # 实体类
│   │   │       ├── repository/     # 数据访问层
│   │   │       ├── service/        # 业务逻辑层
│   │   │       │   └── impl/       # 业务逻辑实现
│   │   │       └── ESMMCRMApplication.java  # 应用启动类
│   │   ├── resources/
│   │   │   ├── application.properties  # 配置文件
│   │   │   └── init.sql           # 数据库初始化脚本
│   │   └── webapp/
│   │       └── WEB-INF/
│   │           └── jsp/           # JSP页面
│   │               ├── customer/  # 客户管理页面
│   │               ├── contact/   # 联系人管理页面
│   │               ├── login.jsp  # 登录页面
│   │               └── index.jsp  # 首页
│   └── test/                      # 测试代码
├── pom.xml                        # Maven配置文件
└── README.md                      # 项目说明文档
```

## 主要功能模块

### 1. 客户管理

- **客户列表**：显示所有客户，支持按名称、等级、行业、省份筛选
- **新增客户**：填写客户基本信息、联系信息、地址信息
- **编辑客户**：修改客户信息
- **客户详情**：查看客户完整信息和关联联系人
- **客户删除**：删除客户（级联删除联系人）

### 2. 联系人管理

- **联系人列表**：显示客户的所有联系人
- **新增联系人**：为客户添加联系人
- **编辑联系人**：修改联系人信息
- **职位变更历史**：查看联系人职位变更记录

### 3. 系统功能

- **用户登录**：Shiro身份认证
- **生日提醒**：首页显示近期过生日的联系人
- **信息完善度**：自动计算客户信息完整度
- **重复检测**：新增客户时检测潜在重复客户

## 数据库设计

### 主要数据表

- `sys_user`：系统用户表
- `customer`：客户信息表
- `contact_person`：联系人表
- `contact_position_history`：联系人职位变更历史表
- `dict_customer_type`：客户类型字典表
- `dict_industry`：行业字典表

### 数据关系

- 一个客户可以有多个联系人（一对多）
- 一个联系人可以有多个职位变更记录（一对多）
- 客户类型和行业使用字典表管理

## 安全机制

- 使用Shiro进行身份认证和授权
- 密码加密存储（BCrypt）
- 登录失败次数限制
- 未授权访问拦截

## 开发说明

### 代码规范

- 遵循Spring Boot最佳实践
- 使用RESTful API设计风格
- 实体类使用JPA注解映射数据库
- 控制器使用@Controller注解
- 服务层使用@Service注解
- 数据访问层使用Spring Data JPA Repository

### 扩展开发

如需添加新功能：
1. 在entity包中创建新的实体类
2. 在repository包中创建数据访问接口
3. 在service包中创建业务逻辑接口和实现
4. 在controller包中创建控制器
5. 在webapp/WEB-INF/jsp中创建相应的页面

## 常见问题

### 1. 数据库连接失败

检查application.properties中的数据库配置是否正确，确保MySQL服务已启动。

### 2. 登录失败

确保使用正确的用户名和密码（admin/admin），并检查数据库中sys_user表是否有管理员数据。

### 3. 页面显示异常

检查是否缺少JSP文件或资源文件，确保Maven依赖已正确导入。

## 许可证

MIT License

## 联系方式

如有问题或建议，请联系开发团队。
