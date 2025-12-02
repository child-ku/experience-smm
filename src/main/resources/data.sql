-- 创建用户表
CREATE TABLE IF NOT EXISTS user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建客户表
CREATE TABLE IF NOT EXISTS customer (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    address VARCHAR(200),
    floor VARCHAR(10),
    preferred_brand VARCHAR(50),
    credit_limit DECIMAL(10,2) DEFAULT 0.00,
    special_requirements VARCHAR(500),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 创建订单表
CREATE TABLE IF NOT EXISTS `order` (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    brand VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT '待配送',
    order_type VARCHAR(20) NOT NULL DEFAULT '电话接单',
    return_bottles INT DEFAULT 0,
    exchange_bottles INT DEFAULT 0,
    notes VARCHAR(500),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customer(id)
);

-- 插入管理员用户
INSERT IGNORE INTO user (username, password, role) VALUES ('admin', 'admin', 'admin');

-- 插入初始客户数据
INSERT IGNORE INTO customer (name, phone, address, floor, preferred_brand, credit_limit, special_requirements) VALUES 
('张三', '13800138001', '北京市朝阳区建国路88号', '10', '娃哈哈', 500.00, '只放门口'),
('李四', '13800138002', '北京市海淀区中关村大街1号', '5', '农夫山泉', 300.00, '需要上楼'),
('王五', '13800138003', '北京市西城区西单北大街120号', '8', '怡宝', 400.00, '无特殊要求');

-- 插入初始订单数据
INSERT IGNORE INTO `order` (order_number, customer_id, brand, quantity, price, total_amount, status, order_type, return_bottles, exchange_bottles, notes) VALUES 
('ORD1234567890', 1, '娃哈哈', 5, 10.00, 50.00, '已完成', '电话接单', 3, 0, '客户要求下午配送'),
('ORD1234567891', 2, '农夫山泉', 3, 12.00, 36.00, '待配送', '浏览器自助下单', 0, 2, '需要带新桶'),
('ORD1234567892', 3, '怡宝', 4, 11.00, 44.00, '配送中', '电话接单', 1, 1, '客户在6楼');
