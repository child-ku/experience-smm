-- 创建数据库
CREATE DATABASE IF NOT EXISTS essm-11 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE essm-11;

-- 创建用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    real_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    status INT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建角色表
CREATE TABLE IF NOT EXISTS sys_role (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    role_desc VARCHAR(200)
);

-- 创建权限表
CREATE TABLE IF NOT EXISTS sys_permission (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    permission_name VARCHAR(50) UNIQUE NOT NULL,
    permission_desc VARCHAR(200),
    url VARCHAR(200)
);

-- 创建用户角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES sys_user(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES sys_role(id) ON DELETE CASCADE
);

-- 创建角色权限关联表
CREATE TABLE IF NOT EXISTS sys_role_permission (
    role_id BIGINT NOT NULL,
    permission_id BIGINT NOT NULL,
    PRIMARY KEY (role_id, permission_id),
    FOREIGN KEY (role_id) REFERENCES sys_role(id) ON DELETE CASCADE,
    FOREIGN KEY (permission_id) REFERENCES sys_permission(id) ON DELETE CASCADE
);

-- 创建危化品表
CREATE TABLE IF NOT EXISTS chemical (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cas_number VARCHAR(50) UNIQUE NOT NULL,
    chinese_name VARCHAR(100) NOT NULL,
    english_name VARCHAR(200),
    molecular_formula VARCHAR(100),
    hazard_category VARCHAR(50),
    storage_temperature VARCHAR(100),
    storage_humidity VARCHAR(100),
    ventilation_requirement TEXT,
    other_requirements TEXT,
    emergency_procedure TEXT,
    msds_file_path VARCHAR(200),
    msds_version VARCHAR(20),
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    creator VARCHAR(50)
);

-- 创建供应商表
CREATE TABLE IF NOT EXISTS supplier (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) UNIQUE NOT NULL,
    contact_person VARCHAR(50),
    contact_phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(200),
    business_license VARCHAR(200),
    status INT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建采购申请表
CREATE TABLE IF NOT EXISTS purchase_application (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    application_no VARCHAR(50) UNIQUE NOT NULL,
    chemical_id BIGINT NOT NULL,
    purchase_quantity INT NOT NULL,
    unit VARCHAR(20),
    application_reason TEXT,
    applicant_id BIGINT NOT NULL,
    application_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status INT DEFAULT 0,
    safety_approver_id BIGINT,
    safety_approve_time DATETIME,
    safety_approve_comment TEXT,
    manager_approver_id BIGINT,
    manager_approve_time DATETIME,
    manager_approve_comment TEXT,
    FOREIGN KEY (chemical_id) REFERENCES chemical(id) ON DELETE CASCADE,
    FOREIGN KEY (applicant_id) REFERENCES sys_user(id) ON DELETE CASCADE
);

-- 创建库存表
CREATE TABLE IF NOT EXISTS inventory (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    chemical_id BIGINT NOT NULL,
    batch_number VARCHAR(50),
    current_quantity INT NOT NULL,
    minimum_quantity INT DEFAULT 0,
    unit VARCHAR(20),
    validity_date DATETIME,
    storage_location VARCHAR(100),
    qr_code_path VARCHAR(200),
    supplier_id BIGINT,
    inbound_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    inbound_operator VARCHAR(50),
    last_update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (chemical_id) REFERENCES chemical(id) ON DELETE CASCADE,
    FOREIGN KEY (supplier_id) REFERENCES supplier(id) ON DELETE SET NULL
);

-- 插入管理员用户
INSERT INTO sys_user (username, password, real_name, email, phone, status) 
VALUES ('admin', 'admin', '系统管理员', 'admin@example.com', '13800138000', 1);

-- 插入管理员角色
INSERT INTO sys_role (role_name, role_desc) 
VALUES ('admin', '系统管理员');

-- 插入用户角色关联
INSERT INTO sys_user_role (user_id, role_id) 
VALUES (1, 1);

-- 插入一些示例危化品数据
INSERT INTO chemical (cas_number, chinese_name, english_name, molecular_formula, hazard_category, storage_temperature, storage_humidity, ventilation_requirement, other_requirements, emergency_procedure, msds_file_path, msds_version, creator) 
VALUES 
('7664-41-7', '氨水', 'Ammonia solution', 'NH3·H2O', '腐蚀', '2-8°C', '40-60%', '通风良好', '远离火源', '泄漏时用大量水冲洗', '/uploads/msds/ammonia.pdf', '1.0', 'admin'),
('7732-18-5', '水', 'Water', 'H2O', '其他', '常温', '不限', '无特殊要求', '无', '无', '/uploads/msds/water.pdf', '1.0', 'admin'),
('67-56-1', '甲醇', 'Methanol', 'CH3OH', '易燃', '0-30°C', '40-60%', '通风良好', '远离火源和氧化剂', '火灾时用二氧化碳灭火器', '/uploads/msds/methanol.pdf', '1.0', 'admin');

-- 插入一些示例供应商数据
INSERT INTO supplier (supplier_name, contact_person, contact_phone, email, address, status) 
VALUES 
('化工原料有限公司', '张三', '13900139001', 'sales@chem.com', '北京市朝阳区化工路1号', 1),
('实验室用品供应商', '李四', '13900139002', 'sales@lab.com', '上海市浦东新区张江高科技园区', 1);
