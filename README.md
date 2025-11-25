# 员工考勤系统

## 项目简介
员工考勤系统是一个基于Spring MVC + MyBatis的企业级应用，用于管理员工的考勤记录，支持管理员、HR和员工三种角色的不同权限操作。

## 技术栈
- **前端**: JSP, CSS, JavaScript
- **后端**: Spring MVC, MyBatis
- **数据库**: MySQL
- **安全**: Apache Shiro
- **连接池**: C3P0
- **日志**: Log4j

## 项目结构
```
src/
├── main/
│   ├── java/
│   │   └── com/
│   │       └── company/
│   │           └── attendance/
│   │               ├── controller/    # 控制器
│   │               ├── dao/          # 数据访问接口
│   │               ├── model/        # 实体类
│   │               ├── service/      # 服务层接口
│   │               │   └── impl/     # 服务层实现
│   │               └── shiro/        # Shiro配置
│   ├── resources/                   # 配置文件
│   │   ├── mapper/                  # MyBatis映射文件
│   │   ├── sql/                     # SQL脚本
│   │   ├── jdbc.properties          # 数据库配置
│   │   ├── log4j.properties         # 日志配置
│   │   ├── mybatis-config.xml       # MyBatis配置
│   │   └── spring-config.xml        # Spring配置
│   └── webapp/                      # Web资源
│       ├── WEB-INF/                 # Web配置
│       │   ├── jsp/                 # JSP页面
│       │   └── web.xml              # Web应用配置
│       └── index.jsp                # 首页
└── test/                            # 测试代码
```

## 数据库配置
1. 创建MySQL数据库：`essm-01`
2. 执行初始化SQL脚本：`src/main/resources/sql/init.sql`

## 部署步骤
1. 克隆项目到本地
2. 配置数据库连接信息（修改`src/main/resources/jdbc.properties`）
3. 部署到Tomcat服务器
4. 访问：`http://localhost:8080/experience-smm/login`

## 初始账号
- **管理员**: admin / 123456
- **HR**: hr / 123456
- **员工**: employee / 123456

## 功能模块
1. **登录/登出**: 基于Shiro的身份验证
2. **管理员功能**: 员工管理（增删改查）
3. **HR功能**: 考勤记录管理（增删改查）
4. **员工功能**: 查看个人考勤记录

## 许可证
MIT License
新建项目，用于用户体验项目测试
