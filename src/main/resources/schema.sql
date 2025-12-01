-- 创建数据库
CREATE DATABASE IF NOT EXISTS chemical_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE chemical_management;

-- 创建化学品表
CREATE TABLE IF NOT EXISTS chemical (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cas_number VARCHAR(50) NOT NULL UNIQUE COMMENT 'CAS号',
    chinese_name VARCHAR(100) NOT NULL COMMENT '中文名称',
    english_name VARCHAR(200) COMMENT '英文名称',
    molecular_formula VARCHAR(100) COMMENT '分子式',
    molecular_weight DECIMAL(10,4) COMMENT '分子量',
    hazardous_class VARCHAR(50) COMMENT '危险类别',
    UN_number VARCHAR(20) COMMENT 'UN编号',
    packing_group VARCHAR(10) COMMENT '包装类别',
    storage_requirements TEXT COMMENT '储存要求',
    emergency_measures TEXT COMMENT '应急措施',
    remarks TEXT COMMENT '备注',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='化学品表';

-- 创建供应商表
CREATE TABLE IF NOT EXISTS supplier (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL COMMENT '供应商名称',
    contact_person VARCHAR(50) COMMENT '联系人',
    contact_phone VARCHAR(20) COMMENT '联系电话',
    address VARCHAR(200) COMMENT '地址',
    email VARCHAR(100) COMMENT '电子邮箱',
    remarks TEXT COMMENT '备注',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='供应商表';

-- 创建采购申请表
CREATE TABLE IF NOT EXISTS purchase_application (
    id INT PRIMARY KEY AUTO_INCREMENT,
    chemical_id INT NOT NULL COMMENT '化学品ID',
    supplier_id INT NOT NULL COMMENT '供应商ID',
    quantity DECIMAL(10,2) NOT NULL COMMENT '申请数量',
    unit VARCHAR(20) NOT NULL COMMENT '单位',
    application_date DATE NOT NULL COMMENT '申请日期',
    applicant VARCHAR(50) NOT NULL COMMENT '申请人',
    reason TEXT COMMENT '申请理由',
    status VARCHAR(20) NOT NULL DEFAULT '待审批' COMMENT '状态：待审批、已批准、已拒绝',
    approval_date DATE COMMENT '审批日期',
    approver VARCHAR(50) COMMENT '审批人',
    remarks TEXT COMMENT '备注',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (chemical_id) REFERENCES chemical(id) ON DELETE CASCADE,
    FOREIGN KEY (supplier_id) REFERENCES supplier(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='采购申请表';

-- 创建库存表
CREATE TABLE IF NOT EXISTS inventory (
    id INT PRIMARY KEY AUTO_INCREMENT,
    chemical_id INT NOT NULL COMMENT '化学品ID',
    supplier_id INT NOT NULL COMMENT '供应商ID',
    purchase_application_id INT COMMENT '采购申请ID',
    batch_number VARCHAR(50) NOT NULL COMMENT '批次号',
    quantity DECIMAL(10,2) NOT NULL COMMENT '数量',
    unit VARCHAR(20) NOT NULL COMMENT '单位',
    expiry_date DATE NOT NULL COMMENT '有效期',
    warehousing_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '入库时间',
    storage_location VARCHAR(100) NOT NULL COMMENT '存储位置',
    status VARCHAR(20) NOT NULL DEFAULT '在库' COMMENT '状态：在库、出库、过期',
    remarks TEXT COMMENT '备注',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (chemical_id) REFERENCES chemical(id) ON DELETE CASCADE,
    FOREIGN KEY (supplier_id) REFERENCES supplier(id) ON DELETE CASCADE,
    FOREIGN KEY (purchase_application_id) REFERENCES purchase_application(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='库存表';

-- 创建用户表
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    role VARCHAR(20) NOT NULL DEFAULT '普通用户' COMMENT '角色：普通用户、管理员',
    name VARCHAR(50) NOT NULL COMMENT '真实姓名',
    email VARCHAR(100) COMMENT '电子邮箱',
    phone VARCHAR(20) COMMENT '联系电话',
    status VARCHAR(20) NOT NULL DEFAULT '启用' COMMENT '状态：启用、禁用',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 插入初始用户数据
INSERT INTO user (username, password, role, name, email, phone) VALUES
('admin', 'admin123', '管理员', '系统管理员', 'admin@example.com', '13800138000'),
('user1', 'user123', '普通用户', '张三', 'zhangsan@example.com', '13800138001'),
('user2', 'user123', '普通用户', '李四', 'lisi@example.com', '13800138002');
