-- 创建数据库
CREATE DATABASE IF NOT EXISTS essm DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE essm;

-- 创建部门表
CREATE TABLE IF NOT EXISTS department (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建用户表
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    real_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    department_id INT,
    role VARCHAR(20) DEFAULT 'user', -- admin, user
    status VARCHAR(20) DEFAULT 'active', -- active, inactive
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES department(id)
);

-- 创建资产分类表
CREATE TABLE IF NOT EXISTS asset_category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建供应商表
CREATE TABLE IF NOT EXISTS supplier (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(50),
    contact_phone VARCHAR(20),
    address TEXT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建资产表
CREATE TABLE IF NOT EXISTS asset (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    specification VARCHAR(100),
    purchase_date DATE NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    supplier_id INT,
    department_id INT,
    user_id INT,
    status VARCHAR(20) DEFAULT 'available', -- available, used, maintenance, discarded
    description TEXT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES asset_category(id),
    FOREIGN KEY (supplier_id) REFERENCES supplier(id),
    FOREIGN KEY (department_id) REFERENCES department(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
);

-- 创建领用申请表
CREATE TABLE IF NOT EXISTS use_application (
    id INT PRIMARY KEY AUTO_INCREMENT,
    asset_id INT NOT NULL,
    applicant_id INT NOT NULL,
    application_date DATE NOT NULL,
    reason TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'pending', -- pending, approved, rejected, issued
    approver_id INT,
    approval_date DATE,
    approval_comment TEXT,
    issuer_id INT,
    issue_date DATE,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (asset_id) REFERENCES asset(id),
    FOREIGN KEY (applicant_id) REFERENCES user(id),
    FOREIGN KEY (approver_id) REFERENCES user(id),
    FOREIGN KEY (issuer_id) REFERENCES user(id)
);

-- 创建资产历史记录表
CREATE TABLE IF NOT EXISTS asset_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    asset_id INT NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    operator_id INT NOT NULL,
    operation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    FOREIGN KEY (asset_id) REFERENCES asset(id),
    FOREIGN KEY (operator_id) REFERENCES user(id)
);

-- 插入初始数据

-- 插入部门数据
INSERT INTO department (name, description) VALUES ('技术部', '负责公司技术研发工作');
INSERT INTO department (name, description) VALUES ('市场部', '负责公司市场推广工作');
INSERT INTO department (name, description) VALUES ('财务部', '负责公司财务管理工作');
INSERT INTO department (name, description) VALUES ('行政部', '负责公司行政后勤工作');

-- 插入用户数据（密码为123456，已加密）
INSERT INTO user (username, password, real_name, email, phone, department_id, role) 
VALUES ('admin', '$2a$10$5Jv8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8', '系统管理员', 'admin@example.com', '13800138000', 4, 'admin');
INSERT INTO user (username, password, real_name, email, phone, department_id) 
VALUES ('user1', '$2a$10$5Jv8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8', '张三', 'zhangsan@example.com', '13800138001', 1);
INSERT INTO user (username, password, real_name, email, phone, department_id) 
VALUES ('user2', '$2a$10$5Jv8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8yJZ7v8', '李四', 'lisi@example.com', '13800138002', 2);

-- 插入资产分类数据
INSERT INTO asset_category (name, description) VALUES ('电脑设备', '包括台式电脑、笔记本电脑等');
INSERT INTO asset_category (name, description) VALUES ('办公家具', '包括办公桌、椅子、文件柜等');
INSERT INTO asset_category (name, description) VALUES ('办公设备', '包括打印机、复印机、传真机等');
INSERT INTO asset_category (name, description) VALUES ('电子设备', '包括手机、平板、相机等');

-- 插入供应商数据
INSERT INTO supplier (name, contact_person, contact_phone, address) 
VALUES ('联想电脑', '王五', '13800138003', '北京市海淀区');
INSERT INTO supplier (name, contact_person, contact_phone, address) 
VALUES ('惠普办公', '赵六', '13800138004', '上海市浦东新区');
INSERT INTO supplier (name, contact_person, contact_phone, address) 
VALUES ('宜家家居', '孙七', '13800138005', '广州市天河区');

-- 插入资产数据
INSERT INTO asset (name, category_id, specification, purchase_date, price, supplier_id, status, description) 
VALUES ('联想台式电脑', 1, 'ThinkCentre M720t', '2023-01-15', 4500.00, 1, 'available', '高性能办公电脑');
INSERT INTO asset (name, category_id, specification, purchase_date, price, supplier_id, status, description) 
VALUES ('惠普笔记本电脑', 1, 'HP ProBook 450 G8', '2023-02-20', 6800.00, 2, 'available', '轻便便携笔记本');
INSERT INTO asset (name, category_id, specification, purchase_date, price, supplier_id, status, description) 
VALUES ('惠普激光打印机', 3, 'HP LaserJet Pro M404n', '2023-03-10', 1200.00, 2, 'available', '高速激光打印机');
INSERT INTO asset (name, category_id, specification, purchase_date, price, supplier_id, status, description) 
VALUES ('宜家办公桌', 2, '贝肯特', '2023-04-05', 1800.00, 3, 'available', '可调节高度办公桌');
INSERT INTO asset (name, category_id, specification, purchase_date, price, supplier_id, status, description) 
VALUES ('iPhone 14', 4, '128GB', '2023-05-12', 5999.00, NULL, 'available', '苹果手机');

-- 插入领用申请数据
INSERT INTO use_application (asset_id, applicant_id, application_date, reason, status) 
VALUES (1, 2, '2023-06-01', '工作需要', 'pending');
INSERT INTO use_application (asset_id, applicant_id, application_date, reason, status, approver_id, approval_date, approval_comment) 
VALUES (2, 1, '2023-06-05', '开发需要', 'approved', 1, '2023-06-06', '同意领用');
