-- 创建数据库（如果不存在）
CREATE DATABASE IF NOT EXISTS essm-17 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用数据库
USE essm-17;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGINT(20) NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    name VARCHAR(50) NOT NULL COMMENT '真实姓名',
    phone VARCHAR(20) COMMENT '手机号码',
    email VARCHAR(50) COMMENT '邮箱',
    status TINYINT(4) DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_username (username),
    INDEX idx_phone (phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 创建客户表
CREATE TABLE IF NOT EXISTS customers (
    id BIGINT(20) NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL COMMENT '客户姓名',
    phone VARCHAR(20) NOT NULL COMMENT '手机号码',
    address VARCHAR(200) NOT NULL COMMENT '详细地址',
    floor VARCHAR(20) COMMENT '楼层',
    preferred_brand VARCHAR(50) COMMENT '偏好品牌',
    credit_limit DECIMAL(10,2) DEFAULT 0.00 COMMENT '信用额度',
    remark TEXT COMMENT '备注信息',
    status TINYINT(4) DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_phone (phone),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户表';

-- 创建订单表
CREATE TABLE IF NOT EXISTS orders (
    id BIGINT(20) NOT NULL AUTO_INCREMENT,
    order_no VARCHAR(32) NOT NULL COMMENT '订单编号',
    customer_id BIGINT(20) NOT NULL COMMENT '客户ID',
    order_type TINYINT(4) NOT NULL COMMENT '订单类型：0-订购，1-退瓶，2-换瓶',
    product_type VARCHAR(50) COMMENT '产品类型',
    quantity INT(11) NOT NULL COMMENT '数量',
    unit_price DECIMAL(10,2) NOT NULL COMMENT '单价',
    total_amount DECIMAL(10,2) NOT NULL COMMENT '总金额',
    status TINYINT(4) NOT NULL DEFAULT 0 COMMENT '订单状态：0-待配送，1-配送中，2-已完成，3-已取消',
    remark TEXT COMMENT '备注信息',
    order_source TINYINT(4) NOT NULL COMMENT '订单来源：0-电话接单，1-自助下单',
    delivery_address VARCHAR(200) NOT NULL COMMENT '配送地址',
    delivery_floor VARCHAR(20) COMMENT '配送楼层',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    INDEX idx_customer_id (customer_id),
    INDEX idx_order_no (order_no),
    INDEX idx_status (status),
    INDEX idx_create_time (create_time),
    FOREIGN KEY (customer_id) REFERENCES customers (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- 插入管理员用户数据（密码：admin，MD5加密后为：21232f297a57a5a743894a0e4a801fc3）
INSERT INTO users (username, password, name, phone, email, status) 
VALUES ('admin', '21232f297a57a5a743894a0e4a801fc3', '系统管理员', '13800138000', 'admin@example.com', 1);

-- 插入示例客户数据
INSERT INTO customers (name, phone, address, floor, preferred_brand, credit_limit, remark, status) 
VALUES 
('张三', '13800138001', '北京市朝阳区建国路88号现代城5栋1单元1001室', '10楼', '农夫山泉', 500.00, '无特殊要求', 1),
('李四', '13800138002', '上海市浦东新区陆家嘴环路1000号恒生银行大厦20楼', '20楼', '怡宝', 1000.00, '只放前台', 1),
('王五', '13800138003', '广州市天河区珠江新城华夏路8号合景国际金融广场30楼', '30楼', '娃哈哈', 800.00, '需要送上楼', 1),
('赵六', '13800138004', '深圳市南山区科技园中区科苑路15号科兴科学园B栋10楼', '10楼', '百岁山', 600.00, '无特殊要求', 1);

-- 插入示例订单数据
INSERT INTO orders (order_no, customer_id, order_type, product_type, quantity, unit_price, total_amount, status, remark, order_source, delivery_address, delivery_floor) 
VALUES 
('202401010001', 1, 0, '农夫山泉5L', 10, 10.00, 100.00, 2, '正常订单', 0, '北京市朝阳区建国路88号现代城5栋1单元1001室', '10楼'),
('202401010002', 2, 0, '怡宝5L', 8, 9.50, 76.00, 1, '配送中', 0, '上海市浦东新区陆家嘴环路1000号恒生银行大厦20楼', '20楼'),
('202401010003', 3, 1, NULL, 5, 2.00, 10.00, 0, '退5个空瓶', 0, '广州市天河区珠江新城华夏路8号合景国际金融广场30楼', '30楼'),
('202401010004', 4, 2, '百岁山5L', 6, 8.00, 48.00, 2, '换6瓶新水', 1, '深圳市南山区科技园中区科苑路15号科兴科学园B栋10楼', '10楼'),
('202401020001', 1, 0, '农夫山泉5L', 12, 10.00, 120.00, 0, '需要明天配送', 0, '北京市朝阳区建国路88号现代城5栋1单元1001室', '10楼');

-- 插入更多示例数据，确保系统有足够的测试数据
INSERT INTO customers (name, phone, address, floor, preferred_brand, credit_limit, remark, status) 
VALUES 
('孙七', '13800138005', '杭州市西湖区文三路90号东部软件园科技大厦15楼', '15楼', '农夫山泉', 700.00, '无特殊要求', 1),
('周八', '13800138006', '南京市鼓楼区中央路201号南京国际广场25楼', '25楼', '怡宝', 900.00, '只放前台', 1),
('吴九', '13800138007', '成都市武侯区人民南路四段1号时代数码大厦18楼', '18楼', '娃哈哈', 600.00, '需要送上楼', 1),
('郑十', '13800138008', '武汉市江汉区解放大道686号世界贸易大厦32楼', '32楼', '百岁山', 800.00, '无特殊要求', 1);

INSERT INTO orders (order_no, customer_id, order_type, product_type, quantity, unit_price, total_amount, status, remark, order_source, delivery_address, delivery_floor) 
VALUES 
('202401020002', 5, 0, '农夫山泉5L', 15, 10.00, 150.00, 2, '正常订单', 0, '杭州市西湖区文三路90号东部软件园科技大厦15楼', '15楼'),
('202401020003', 6, 0, '怡宝5L', 10, 9.50, 95.00, 1, '配送中', 0, '南京市鼓楼区中央路201号南京国际广场25楼', '25楼'),
('202401020004', 7, 1, NULL, 8, 2.00, 16.00, 0, '退8个空瓶', 0, '成都市武侯区人民南路四段1号时代数码大厦18楼', '18楼'),
('202401020005', 8, 2, '百岁山5L', 10, 8.00, 80.00, 2, '换10瓶新水', 1, '武汉市江汉区解放大道686号世界贸易大厦32楼', '32楼'),
('202401030001', 5, 0, '农夫山泉5L', 20, 10.00, 200.00, 0, '需要后天配送', 0, '杭州市西湖区文三路90号东部软件园科技大厦15楼', '15楼');
