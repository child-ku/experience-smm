-- 创建数据库
CREATE DATABASE IF NOT EXISTS essm_14 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE essm_14;

-- 创建古籍表
CREATE TABLE IF NOT EXISTS ancient_book (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL COMMENT '题名',
    author VARCHAR(255) COMMENT '作者',
    version VARCHAR(100) COMMENT '版本',
    year VARCHAR(50) COMMENT '年代',
    format VARCHAR(100) COMMENT '版式',
    size VARCHAR(100) COMMENT '尺寸',
    preservation_status VARCHAR(100) COMMENT '保存状态',
    restoration_history TEXT COMMENT '修复历史',
    cultural_level VARCHAR(50) COMMENT '文物级别：一级文物、二级文物、普通古籍',
    digitization_status VARCHAR(50) COMMENT '数字化状态：待数字化、采集中、处理中、已发布、已归档',
    parent_book_id BIGINT COMMENT '父古籍ID（同一古籍的不同版本关联）',
    research_links TEXT COMMENT '相关研究文献链接',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_book_id) REFERENCES ancient_book(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='古籍表';

-- 创建采集方案表
CREATE TABLE IF NOT EXISTS collection_plan (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    book_id BIGINT NOT NULL COMMENT '古籍ID',
    resolution VARCHAR(50) COMMENT '分辨率',
    color_mode VARCHAR(50) COMMENT '色彩模式',
    light_requirements TEXT COMMENT '光源要求',
    other_parameters TEXT COMMENT '其他参数',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (book_id) REFERENCES ancient_book(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='采集方案表';

-- 创建采集设备表
CREATE TABLE IF NOT EXISTS collection_device (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL COMMENT '设备名称',
    type VARCHAR(50) COMMENT '设备类型：扫描设备、拍摄设备',
    status VARCHAR(50) COMMENT '设备状态：可用、预约中、维修中',
    description TEXT COMMENT '设备描述',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='采集设备表';

-- 创建设备预约表
CREATE TABLE IF NOT EXISTS device_reservation (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    device_id BIGINT NOT NULL COMMENT '设备ID',
    technician_id BIGINT NOT NULL COMMENT '技术员ID',
    reservation_time DATETIME NOT NULL COMMENT '预约时间',
    end_time DATETIME NOT NULL COMMENT '结束时间',
    status VARCHAR(50) COMMENT '预约状态：已预约、已使用、已取消',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (device_id) REFERENCES collection_device(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='设备预约表';

-- 创建技术员表
CREATE TABLE IF NOT EXISTS technician (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL COMMENT '技术员姓名',
    phone VARCHAR(20) COMMENT '联系电话',
    email VARCHAR(100) COMMENT '邮箱',
    status VARCHAR(50) COMMENT '状态：在职、离职',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技术员表';

-- 创建采集任务表
CREATE TABLE IF NOT EXISTS collection_task (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    book_id BIGINT NOT NULL COMMENT '古籍ID',
    plan_id BIGINT NOT NULL COMMENT '采集方案ID',
    technician_id BIGINT NOT NULL COMMENT '技术员ID',
    device_id BIGINT NOT NULL COMMENT '设备ID',
    start_time DATETIME COMMENT '开始时间',
    end_time DATETIME COMMENT '结束时间',
    progress INT COMMENT '采集进度（0-100）',
    status VARCHAR(50) COMMENT '任务状态：待分配、进行中、已完成、已取消',
    notes TEXT COMMENT '备注',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (book_id) REFERENCES ancient_book(id),
    FOREIGN KEY (plan_id) REFERENCES collection_plan(id),
    FOREIGN KEY (technician_id) REFERENCES technician(id),
    FOREIGN KEY (device_id) REFERENCES collection_device(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='采集任务表';

-- 创建原始图像表
CREATE TABLE IF NOT EXISTS raw_image (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    task_id BIGINT NOT NULL COMMENT '采集任务ID',
    file_path VARCHAR(500) NOT NULL COMMENT '文件路径',
    file_name VARCHAR(255) NOT NULL COMMENT '文件名',
    file_size BIGINT COMMENT '文件大小（字节）',
    resolution VARCHAR(50) COMMENT '分辨率',
    color_mode VARCHAR(50) COMMENT '色彩模式',
    capture_time DATETIME COMMENT '拍摄时间',
    status VARCHAR(50) COMMENT '状态：已保存、已备份、已删除',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES collection_task(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='原始图像表';

-- 创建用户表
CREATE TABLE IF NOT EXISTS user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    name VARCHAR(255) NOT NULL COMMENT '姓名',
    phone VARCHAR(20) COMMENT '联系电话',
    email VARCHAR(100) COMMENT '邮箱',
    role VARCHAR(50) COMMENT '角色：管理员、技术员、普通用户',
    status VARCHAR(50) COMMENT '状态：启用、禁用',
    created_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 初始化管理员用户
INSERT INTO user (username, password, name, phone, email, role, status) 
VALUES ('admin', '$2a$10$eCwW6pB8eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9', '系统管理员', '13800138000', 'admin@esmm.com', '管理员', '启用') 
ON DUPLICATE KEY UPDATE password='$2a$10$eCwW6pB8eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9eZ9', name='系统管理员', phone='13800138000', email='admin@esmm.com', role='管理员', status='启用';

-- 初始化技术员数据
INSERT INTO technician (name, phone, email, status) 
VALUES ('张三', '13800138001', 'zhangsan@esmm.com', '在职'),
       ('李四', '13800138002', 'lisi@esmm.com', '在职'),
       ('王五', '13800138003', 'wangwu@esmm.com', '在职') 
ON DUPLICATE KEY UPDATE phone=VALUES(phone), email=VALUES(email), status=VALUES(status);

-- 初始化采集设备数据
INSERT INTO collection_device (name, type, status, description) 
VALUES ('专业扫描仪A', '扫描设备', '可用', '高分辨率专业扫描仪，适用于古籍扫描'),
       ('专业扫描仪B', '扫描设备', '可用', '高分辨率专业扫描仪，适用于古籍扫描'),
       ('专业相机A', '拍摄设备', '可用', '高像素专业相机，适用于古籍拍摄'),
       ('专业相机B', '拍摄设备', '可用', '高像素专业相机，适用于古籍拍摄') 
ON DUPLICATE KEY UPDATE type=VALUES(type), status=VALUES(status), description=VALUES(description);

-- 初始化古籍数据
INSERT INTO ancient_book (title, author, version, year, format, size, preservation_status, restoration_history, cultural_level, digitization_status, parent_book_id, research_links) 
VALUES ('论语', '孔子', '宋刻本', '宋代', '线装', '21cm×13cm', '良好', '清代乾隆年间修复过一次', '一级文物', '待数字化', NULL, 'https://baike.baidu.com/item/%E8%AE%BA%E8%AF%AD/13912'),
       ('论语', '孔子', '明刻本', '明代', '线装', '20cm×12cm', '较好', '民国时期修复过一次', '二级文物', '待数字化', 1, 'https://baike.baidu.com/item/%E8%AE%BA%E8%AF%AD/13912'),
       ('孟子', '孟子', '元刻本', '元代', '线装', '22cm×14cm', '良好', '清代嘉庆年间修复过一次', '一级文物', '待数字化', NULL, 'https://baike.baidu.com/item/%E5%AD%9F%E5%AD%90/2171') 
ON DUPLICATE KEY UPDATE author=VALUES(author), version=VALUES(version), year=VALUES(year), format=VALUES(format), size=VALUES(size), preservation_status=VALUES(preservation_status), restoration_history=VALUES(restoration_history), cultural_level=VALUES(cultural_level), digitization_status=VALUES(digitization_status), parent_book_id=VALUES(parent_book_id), research_links=VALUES(research_links);