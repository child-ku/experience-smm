# ESMM-17 瓶装水订单管理系统

## 项目简介
这是一个基于Spring Boot的瓶装水订单管理系统，实现客户管理和订单管理功能，支持电话接单和自助下单，可跟踪订单状态，记录退瓶换瓶信息。

## 功能要求

### 客户管理
1. 客户档案（姓名、电话、地址、楼层、偏好品牌）
2. 历史订单记录
3. 信用额度设置
4. 特殊要求备注（如只放门口）

### 订单管理
1. 电话接单登记
2. 浏览器自助下单
3. 订单状态跟踪（待配送、配送中、已完成）
4. 退瓶/换瓶记录

## 技术要求
1. **技术栈**：Spring Boot、Spring Data JPA、Apache Shiro、JSP、JSTL、JavaScript
2. **数据库**：MySQL 5.7+
3. **JDK**：1.8
4. **构建工具**：Maven

## 数据库配置
1. 创建数据库 `essm-17`
2. 数据库账号：root，密码：root
3. 项目启动时自动初始化管理员账号和测试数据

## 管理员账号
- 用户名：admin
- 密码：admin

## 运行方法

### 方法一：使用Maven命令运行
```bash
mvn spring-boot:run
```

### 方法二：打包后运行
```bash
mvn clean package
java -jar target/esmm-17-0.0.1-SNAPSHOT.jar
```

## 访问地址
- 登录页面：http://localhost:8080/login
- 系统首页：http://localhost:8080/index

## 项目结构
```
src/
├── main/
│   ├── java/com/esmm/
│   │   ├── controller/      # 控制器层
│   │   ├── entity/          # 实体类
│   │   ├── init/            # 数据初始化
│   │   ├── repository/      # 数据访问层
│   │   ├── shiro/           # Shiro权限配置
│   │   └── Esmm17Application.java  # 主启动类
│   ├── resources/
│   │   ├── application.properties  # 配置文件
│   │   └── static/          # 静态资源
│   └── webapp/WEB-INF/jsp/  # JSP页面
└── test/                    # 测试代码
```

## 功能说明

### 客户管理
1. 客户列表：展示所有客户信息，支持增删改查
2. 添加客户：录入客户基本信息、偏好品牌、信用额度等
3. 编辑客户：修改客户信息
4. 查看客户：展示客户详细信息和历史订单记录

### 订单管理
1. 订单列表：展示所有订单信息，支持状态更新
2. 添加订单：选择客户，录入订单信息，支持退瓶换瓶记录
3. 编辑订单：修改订单信息
4. 查看订单：展示订单详细信息
5. 订单状态跟踪：支持待配送→配送中→已完成的状态流转
