# 部署指南

本文档详细介绍了合同管理系统的部署步骤和配置说明。

## 系统要求

### 硬件要求
- CPU: 2核或以上
- 内存: 4GB或以上
- 磁盘: 20GB或以上可用空间

### 软件要求
- JDK 1.8或更高版本
- MySQL 8.0或更高版本
- Maven 3.6或更高版本（仅开发环境需要）

## 快速部署

### 1. 环境准备

#### 安装Java
```bash
# Ubuntu/Debian
sudo apt update
sudo apt install openjdk-8-jdk

# CentOS/RHEL
sudo yum install java-1.8.0-openjdk

# Windows
下载并安装JDK 1.8: https://www.oracle.com/java/technologies/javase/javase8-archive-downloads.html
```

#### 安装MySQL
```bash
# Ubuntu/Debian
sudo apt update
sudo apt install mysql-server

# CentOS/RHEL
sudo yum install mysql-server

# Windows
下载并安装MySQL 8.0: https://dev.mysql.com/downloads/mysql/
```

#### 安装Maven（开发环境）
```bash
# Ubuntu/Debian
sudo apt install maven

# CentOS/RHEL
sudo yum install maven

# Windows
下载并安装Maven: https://maven.apache.org/download.cgi
```

### 2. 数据库配置

#### 创建数据库
```sql
CREATE DATABASE contract_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

#### 执行初始化脚本
```bash
mysql -u root -p contract_management < src/main/resources/init.sql
```

#### 配置数据库用户权限
```sql
CREATE USER 'contract_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON contract_management.* TO 'contract_user'@'localhost';
FLUSH PRIVILEGES;
```

### 3. 项目配置

#### 修改数据库连接配置
编辑 `src/main/resources/application.properties`:

```properties
# 数据库连接配置
spring.datasource.url=jdbc:mysql://localhost:3306/contract_management?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai
spring.datasource.username=contract_user
spring.datasource.password=your_password

# 文件上传配置
spring.servlet.multipart.max-file-size=10MB
spring.servlet.multipart.max-request-size=100MB

# 服务器配置
server.port=8080
server.servlet.context-path=/

# MyBatis配置
mybatis.mapper-locations=classpath:mapper/*.xml
mybatis.type-aliases-package=com.contract.pojo

# 日志配置
logging.level.com.contract=DEBUG
logging.file.name=logs/contract-management.log
```

### 4. 编译项目

#### 使用Maven编译
```bash
mvn clean package -DskipTests
```

#### 使用启动脚本（Windows）
```batch
start.bat
```

### 5. 启动项目

#### 直接运行Jar包
```bash
java -jar target/experience-smm-1.0.0.jar
```

#### 使用nohup后台运行（Linux）
```bash
nohup java -jar target/experience-smm-1.0.0.jar > logs/console.log 2>&1 &
```

#### 使用systemd管理（Linux）
创建 `/etc/systemd/system/contract-management.service`:

```ini
[Unit]
Description=Contract Management System
After=syslog.target network.target

[Service]
User=contract
Group=contract
WorkingDirectory=/opt/contract-management
ExecStart=/usr/bin/java -jar experience-smm-1.0.0.jar
SuccessExitStatus=143
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

启动服务:
```bash
sudo systemctl daemon-reload
sudo systemctl start contract-management
sudo systemctl enable contract-management
```

### 6. 访问系统

打开浏览器访问: http://localhost:8080

默认用户:
- 管理员: admin / 123456
- 部门经理: manager / 123456
- 员工: employee / 123456
- 财务: finance / 123456

## 生产环境部署

### 1. 服务器配置

#### 操作系统优化
```bash
# 调整文件描述符限制
echo "* soft nofile 65536" >> /etc/security/limits.conf
echo "* hard nofile 65536" >> /etc/security/limits.conf

# 调整JVM参数
export JAVA_OPTS="-Xms2g -Xmx4g -XX:+UseG1GC -XX:MaxGCPauseMillis=200"
```

#### 数据库优化
```sql
-- 调整MySQL配置
innodb_buffer_pool_size = 2G
innodb_log_file_size = 512M
innodb_flush_log_at_trx_commit = 2
max_connections = 200
```

### 2. 安全配置

#### 配置HTTPS
编辑 `application.properties`:
```properties
server.port=443
server.ssl.key-store=classpath:keystore.p12
server.ssl.key-store-password=your_password
server.ssl.keyStoreType=PKCS12
server.ssl.keyAlias=tomcat
```

#### 配置防火墙
```bash
# Ubuntu/Debian
sudo ufw allow 443/tcp
sudo ufw enable

# CentOS/RHEL
sudo firewall-cmd --add-port=443/tcp --permanent
sudo firewall-cmd --reload
```

### 3. 监控配置

#### 使用Spring Boot Actuator
添加依赖:
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
```

配置监控端点:
```properties
management.endpoints.web.exposure.include=health,info,metrics,prometheus
management.endpoint.health.show-details=always
```

#### 使用Prometheus和Grafana
配置Prometheus采集:
```yaml
scrape_configs:
  - job_name: 'contract-management'
    scrape_interval: 15s
    metrics_path: '/actuator/prometheus'
    static_configs:
      - targets: ['localhost:8080']
```

## 故障排除

### 常见问题

#### 1. 数据库连接失败
- 检查数据库服务是否启动
- 检查数据库连接配置
- 检查数据库用户权限
- 检查防火墙设置

#### 2. 端口被占用
```bash
# Linux
netstat -tlnp | grep 8080
kill -9 <pid>

# Windows
netstat -ano | findstr :8080
taskkill /PID <pid> /F
```

#### 3. 内存不足
- 调整JVM参数
- 增加服务器内存
- 优化代码

#### 4. 日志查看
```bash
# 查看控制台日志
tail -f logs/console.log

# 查看应用日志
tail -f logs/contract-management.log
```

## 备份与恢复

### 数据库备份
```bash
mysqldump -u root -p contract_management > backup.sql
```

### 数据库恢复
```bash
mysql -u root -p contract_management < backup.sql
```

### 文件备份
```bash
tar -czf uploads-backup.tar.gz uploads/
```

## 升级指南

### 1. 备份数据
```bash
# 备份数据库
mysqldump -u root -p contract_management > backup-$(date +%Y%m%d).sql

# 备份上传文件
tar -czf uploads-backup-$(date +%Y%m%d).tar.gz uploads/
```

### 2. 停止服务
```bash
# Linux
sudo systemctl stop contract-management

# Windows
Ctrl+C
```

### 3. 部署新版本
```bash
# 替换Jar包
cp new-version.jar target/experience-smm-1.0.0.jar

# 启动服务
sudo systemctl start contract-management
```

### 4. 验证升级
- 访问系统确认功能正常
- 检查日志是否有错误
- 验证数据完整性

## 联系方式

如有部署问题，请联系技术支持:
- 邮箱: support@contract.com
- 电话: 400-123-4567