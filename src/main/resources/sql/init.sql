-- 创建数据库
CREATE DATABASE IF NOT EXISTS essm-04 DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE essm-04;

-- 创建用户表
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) NOT NULL COMMENT '真实姓名',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '电话',
    department_id INT COMMENT '部门ID',
    role VARCHAR(20) NOT NULL DEFAULT 'user' COMMENT '角色：admin（管理员）、manager（部门经理）、user（普通用户）',
    status VARCHAR(10) NOT NULL DEFAULT 'active' COMMENT '状态：active（激活）、inactive（未激活）、locked（锁定）',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) COMMENT '用户表';

-- 创建部门表
CREATE TABLE IF NOT EXISTS department (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '部门ID',
    name VARCHAR(100) NOT NULL UNIQUE COMMENT '部门名称',
    description VARCHAR(200) COMMENT '部门描述',
    parent_id INT DEFAULT 0 COMMENT '父部门ID',
    level INT NOT NULL DEFAULT 1 COMMENT '部门级别',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) COMMENT '部门表';

-- 创建资产分类表
CREATE TABLE IF NOT EXISTS asset_category (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
    name VARCHAR(100) NOT NULL UNIQUE COMMENT '分类名称',
    description VARCHAR(200) COMMENT '分类描述',
    parent_id INT DEFAULT 0 COMMENT '父分类ID',
    level INT NOT NULL DEFAULT 1 COMMENT '分类级别',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) COMMENT '资产分类表';

-- 创建资产信息表
CREATE TABLE IF NOT EXISTS asset_info (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '资产ID',
    asset_name VARCHAR(100) NOT NULL COMMENT '资产名称',
    category_id INT NOT NULL COMMENT '分类ID',
    specification VARCHAR(100) COMMENT '规格',
    model VARCHAR(100) COMMENT '型号',
    unit VARCHAR(20) NOT NULL COMMENT '单位',
    quantity INT NOT NULL DEFAULT 1 COMMENT '数量',
    price DECIMAL(10,2) NOT NULL COMMENT '单价',
    total_value DECIMAL(10,2) NOT NULL COMMENT '总价',
    purchase_date DATE NOT NULL COMMENT '购买日期',
    supplier VARCHAR(100) COMMENT '供应商',
    department_id INT NOT NULL COMMENT '所属部门ID',
    user_id INT COMMENT '使用人ID',
    status VARCHAR(20) NOT NULL DEFAULT 'available' COMMENT '状态：available（可用）、in_use（使用中）、maintenance（维修中）、discarded（已报废）',
    location VARCHAR(100) COMMENT '存放位置',
    description VARCHAR(200) COMMENT '资产描述',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (category_id) REFERENCES asset_category(id),
    FOREIGN KEY (department_id) REFERENCES department(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
) COMMENT '资产信息表';

-- 创建资产申请表
CREATE TABLE IF NOT EXISTS asset_apply (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '申请ID',
    asset_id INT NOT NULL COMMENT '资产ID',
    applicant_id INT NOT NULL COMMENT '申请人ID',
    apply_type VARCHAR(20) NOT NULL COMMENT '申请类型：use（使用申请）、return（归还申请）、maintenance（维修申请）、discard（报废申请）',
    apply_quantity INT NOT NULL DEFAULT 1 COMMENT '申请数量',
    apply_reason VARCHAR(200) NOT NULL COMMENT '申请理由',
    apply_date DATE NOT NULL DEFAULT CURRENT_DATE COMMENT '申请日期',
    approver_id INT COMMENT '审批人ID',
    approval_status VARCHAR(20) NOT NULL DEFAULT 'pending' COMMENT '审批状态：pending（待审批）、approved（已批准）、rejected（已拒绝）',
    approval_opinion VARCHAR(200) COMMENT '审批意见',
    approval_date DATE COMMENT '审批日期',
    handover_date DATE COMMENT '交接日期',
    handover_person VARCHAR(50) COMMENT '交接人',
    receiver_person VARCHAR(50) COMMENT '接收人',
    status VARCHAR(20) NOT NULL DEFAULT 'active' COMMENT '状态：active（有效）、cancelled（已取消）、completed（已完成）',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (asset_id) REFERENCES asset_info(id),
    FOREIGN KEY (applicant_id) REFERENCES user(id),
    FOREIGN KEY (approver_id) REFERENCES user(id)
) COMMENT '资产申请表';

-- 创建资产操作历史表
CREATE TABLE IF NOT EXISTS asset_history (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '历史ID',
    asset_id INT NOT NULL COMMENT '资产ID',
    asset_name VARCHAR(100) NOT NULL COMMENT '资产名称',
    operation_type VARCHAR(20) NOT NULL COMMENT '操作类型：create（创建）、update（更新）、delete（删除）、apply（申请）、approve（审批）、handover（交接）、return（归还）',
    operation_content VARCHAR(200) NOT NULL COMMENT '操作内容',
    operator_id INT NOT NULL COMMENT '操作人ID',
    operator_name VARCHAR(50) NOT NULL COMMENT '操作人姓名',
    operation_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (asset_id) REFERENCES asset_info(id),
    FOREIGN KEY (operator_id) REFERENCES user(id)
) COMMENT '资产操作历史表';

-- 插入初始部门数据
INSERT INTO department (name, description, parent_id, level) VALUES
('技术部', '负责公司技术研发工作', 0, 1),
('市场部', '负责公司市场推广工作', 0, 1),
('销售部', '负责公司产品销售工作', 0, 1),
('人力资源部', '负责人力资源管理工作', 0, 1),
('财务部', '负责公司财务管理工作', 0, 1);

-- 插入初始用户数据（密码为123456的MD5加密）
INSERT INTO user (username, password, real_name, email, phone, department_id, role, status) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员', 'admin@essm.com', '13800138000', 1, 'admin', 'active'),
('manager1', 'e10adc3949ba59abbe56e057f20f883e', '技术部经理', 'manager1@essm.com', '13800138001', 1, 'manager', 'active'),
('manager2', 'e10adc3949ba59abbe56e057f20f883e', '市场部经理', 'manager2@essm.com', '13800138002', 2, 'manager', 'active'),
('user1', 'e10adc3949ba59abbe56e057f20f883e', '张三', 'user1@essm.com', '13800138003', 1, 'user', 'active'),
('user2', 'e10adc3949ba59abbe56e057f20f883e', '李四', 'user2@essm.com', '13800138004', 2, 'user', 'active');

-- 插入初始资产分类数据
INSERT INTO asset_category (name, description, parent_id, level) VALUES
('办公设备', '办公使用的设备', 0, 1),
('电脑设备', '电脑相关设备', 1, 2),
('办公家具', '办公使用的家具', 1, 2),
('电子设备', '电子类设备', 0, 1),
('通讯设备', '通讯相关设备', 4, 2),
('测试设备', '测试使用的设备', 0, 1);

-- 插入初始资产信息数据
INSERT INTO asset_info (asset_name, category_id, specification, model, unit, quantity, price, total_value, purchase_date, supplier, department_id, user_id, status, location, description) VALUES
('联想笔记本电脑', 2, '15.6英寸', 'ThinkPad T490', '台', 5, 5000.00, 25000.00, '2023-01-15', '联想科技', 1, 4, 'in_use', '技术部办公室', '用于技术开发工作'),
('惠普打印机', 2, '黑白激光', 'HP LaserJet Pro M404dn', '台', 2, 2000.00, 4000.00, '2023-02-20', '惠普科技', 1, NULL, 'available', '技术部办公室', '用于打印文档'),
('办公桌椅', 3, '实木', '办公套装', '套', 10, 1500.00, 15000.00, '2023-03-10', '办公家具厂', 1, NULL, 'available', '仓库', '办公使用的桌椅'),
('iPhone 14', 5, '128GB', 'iPhone 14', '部', 3, 6999.00, 20997.00, '2023-04-05', '苹果公司', 2, 5, 'in_use', '市场部办公室', '用于市场推广工作'),
('测试仪器', 6, '高精度', 'TestModel-001', '台', 2, 10000.00, 20000.00, '2023-05-18', '测试设备厂', 1, NULL, 'available', '实验室', '用于产品测试');