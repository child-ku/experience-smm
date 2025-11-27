# 合同管理系统

一个基于Spring Boot + Shiro + MyBatis + MySQL的企业级合同管理系统，提供合同的全生命周期管理，包括合同创建、审批、执行、归档等功能。

## 功能特性

### 核心功能
- **用户管理**：用户登录、权限控制、角色管理
- **合同管理**：合同创建、编辑、查看、删除、提交审批
- **审批流程**：多级审批机制，支持合同金额分级审批
- **附件管理**：合同附件上传、下载、管理
- **权限控制**：基于Shiro的细粒度权限控制
- **状态管理**：合同状态全生命周期跟踪

### 技术栈
- **后端框架**：Spring Boot 2.7.x
- **安全框架**：Apache Shiro 1.11.x
- **持久层框架**：MyBatis 3.5.x
- **数据库**：MySQL 8.0+
- **前端技术**：JSP + JSTL + Bootstrap 5
- **文件上传**：Spring Boot Multipart

## 项目结构

```
experience-smm/
├── src/
│   ├── main/
│   │   ├── java/com/contract/
│   │   │   ├── controller/          # 控制器层
│   │   │   ├── mapper/              # Mapper接口层
│   │   │   ├── pojo/                # 实体类
│   │   │   ├── service/             # 服务层接口
│   │   │   ├── service/impl/        # 服务层实现
│   │   │   └── shiro/               # Shiro配置
│   │   ├── resources/
│   │   │   ├── mapper/              # MyBatis映射文件
│   │   │   ├── application.properties  # 应用配置
│   │   │   └── init.sql             # 数据库初始化脚本
│   │   └── webapp/
│   │       └── WEB-INF/views/       # JSP视图
│   └── test/                        # 测试代码
├── pom.xml                          # Maven配置
└── README.md                        # 项目说明
```

## 数据库设计

### 主要表结构

#### 用户表 (user)
- id: 用户ID（主键）
- username: 用户名（唯一）
- password: 密码（MD5加密）
- name: 真实姓名
- email: 邮箱
- phone: 电话
- department: 部门
- role: 角色
- status: 状态（1-启用，0-禁用）

#### 合同表 (contract)
- id: 合同ID（主键）
- contract_no: 合同编号（唯一）
- contract_name: 合同名称
- contract_type: 合同类型
- counterparty: 签约对象
- amount: 合同金额
- sign_date: 签约日期
- effective_date: 生效日期
- expire_date: 到期日期
- status: 合同状态
- main_clauses: 主要条款
- delivery_content: 交付内容
- service_standard: 服务标准
- liability: 违约责任
- creator_id: 创建人ID

#### 合同附件表 (contract_attachment)
- id: 附件ID（主键）
- contract_id: 合同ID（外键）
- file_name: 存储文件名
- original_filename: 原始文件名
- file_path: 文件路径
- file_size: 文件大小
- uploader_id: 上传人ID
- upload_time: 上传时间

#### 合同审批表 (contract_approval)
- id: 审批ID（主键）
- contract_id: 合同ID（外键）
- approver_id: 审批人ID
- approval_order: 审批顺序
- result: 审批结果
- comment: 审批意见
- approval_date: 审批时间

## 权限设计

### 角色定义
- **admin**: 系统管理员（拥有所有权限）
- **manager**: 部门经理（合同审批、管理权限）
- **employee**: 员工（合同创建、编辑权限）
- **finance**: 财务人员（财务相关审批）

### 权限列表
- contract:list - 查看合同列表
- contract:add - 添加合同
- contract:edit - 编辑合同
- contract:delete - 删除合同
- contract:approve - 审批合同

## 安装部署

### 环境要求
- JDK 1.8+
- MySQL 8.0+
- Maven 3.6+

### 部署步骤

1. **创建数据库**
```sql
CREATE DATABASE contract_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. **执行初始化脚本**
```bash
mysql -u root -p contract_management < src/main/resources/init.sql
```

3. **配置数据库连接**
编辑 `src/main/resources/application.properties`：
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/contract_management?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
spring.datasource.username=root
spring.datasource.password=your_password
```

4. **编译运行**
```bash
mvn clean package
java -jar target/experience-smm-1.0.0.jar
```

5. **访问系统**
打开浏览器访问：http://localhost:8080

### 默认用户
- 管理员：admin / 123456
- 部门经理：manager / 123456
- 员工：employee / 123456
- 财务：finance / 123456

## 业务流程

### 合同创建流程
1. 员工登录系统
2. 进入合同管理页面
3. 点击"新建合同"按钮
4. 填写合同基本信息
5. 保存合同（状态为草稿）
6. 上传合同附件
7. 提交审批

### 合同审批流程
1. 合同提交审批后状态变为"审批中"
2. 部门经理进行一级审批
3. 根据合同金额判断是否需要多级审批：
   - 金额 < 10万：部门经理审批即可
   - 10万 ≤ 金额 < 50万：部门经理 + 财务审批
   - 金额 ≥ 50万：部门经理 + 财务 + 总经理审批
4. 所有审批通过后合同状态变为"已生效"
5. 任意审批人拒绝则合同状态变为"已拒绝"

### 合同执行流程
1. 合同生效后进入执行阶段
2. 跟踪合同执行情况
3. 合同到期前提醒相关人员
4. 合同执行完成后归档

## 系统特性

### 安全性
- 密码MD5加密存储
- 基于角色的权限控制
- 防止SQL注入攻击
- 文件上传安全限制

### 易用性
- 直观的用户界面
- 响应式设计
- 操作流程清晰
- 实时状态反馈

### 扩展性
- 模块化设计
- 易于添加新功能
- 支持自定义审批流程
- 可配置的权限体系

## 开发说明

### 代码规范
- 遵循Spring Boot最佳实践
- 使用MyBatis注解或XML配置
- 控制器层使用@Controller注解
- 服务层使用@Service注解
- 事务管理使用@Transactional注解

### 开发流程
1. 创建实体类（pojo）
2. 创建Mapper接口和XML文件
3. 创建Service接口和实现类
4. 创建Controller类
5. 创建JSP视图页面
6. 配置Shiro权限

## 常见问题

### 1. 数据库连接失败
- 检查数据库服务是否启动
- 检查数据库连接配置
- 检查数据库用户权限

### 2. 上传文件失败
- 检查文件大小是否超过限制
- 检查上传目录权限
- 检查文件格式是否允许

### 3. 权限不足
- 检查当前用户角色
- 检查权限配置
- 联系系统管理员

## 技术支持

如有问题或建议，请联系：
- 邮箱：support@contract.com
- 电话：400-123-4567

## 许可证

MIT License

Copyright (c) 2024 Contract Management System
