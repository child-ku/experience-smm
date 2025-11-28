-- 创建数据库（如果不存在）
CREATE DATABASE IF NOT EXISTS `essm-05` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `essm-05`;

-- 系统用户表
CREATE TABLE IF NOT EXISTS `sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `real_name` varchar(50) NOT NULL COMMENT '真实姓名',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) DEFAULT NULL COMMENT '电话',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 客户信息表
CREATE TABLE IF NOT EXISTS `customer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '客户ID',
  `customer_name` varchar(100) NOT NULL COMMENT '客户名称',
  `customer_type` varchar(50) DEFAULT NULL COMMENT '客户类型',
  `industry` varchar(50) DEFAULT NULL COMMENT '所属行业',
  `customer_level` varchar(20) DEFAULT NULL COMMENT '客户等级（VIP、重要、普通）',
  `company_size` varchar(50) DEFAULT NULL COMMENT '企业规模',
  `establish_date` date DEFAULT NULL COMMENT '成立时间',
  `credit_code` varchar(50) DEFAULT NULL COMMENT '统一社会信用代码',
  `phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `phone2` varchar(20) DEFAULT NULL COMMENT '备用电话',
  `email` varchar(100) DEFAULT NULL COMMENT '电子邮箱',
  `fax` varchar(20) DEFAULT NULL COMMENT '传真',
  `website` varchar(200) DEFAULT NULL COMMENT '网站地址',
  `qq` varchar(20) DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(50) DEFAULT NULL COMMENT '微信',
  `province` varchar(50) DEFAULT NULL COMMENT '省份',
  `city` varchar(50) DEFAULT NULL COMMENT '城市',
  `district` varchar(50) DEFAULT NULL COMMENT '区县',
  `address` varchar(500) DEFAULT NULL COMMENT '详细地址',
  `zip_code` varchar(10) DEFAULT NULL COMMENT '邮编',
  `customer_desc` text COMMENT '客户简介',
  `remark` text COMMENT '备注信息',
  `info_complete_rate` int(11) DEFAULT '0' COMMENT '信息完善度(百分比)',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-活跃，0-停用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_name` (`customer_name`),
  KEY `idx_customer_level` (`customer_level`),
  KEY `idx_industry` (`industry`),
  KEY `idx_province` (`province`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='客户信息表';

-- 联系人表
CREATE TABLE IF NOT EXISTS `contact_person` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '联系人ID',
  `customer_id` bigint(20) NOT NULL COMMENT '客户ID',
  `name` varchar(50) NOT NULL COMMENT '联系人姓名',
  `gender` varchar(10) DEFAULT NULL COMMENT '性别',
  `position` varchar(100) DEFAULT NULL COMMENT '职位',
  `department` varchar(100) DEFAULT NULL COMMENT '部门',
  `phone` varchar(20) DEFAULT NULL COMMENT '办公电话',
  `mobile` varchar(20) DEFAULT NULL COMMENT '移动电话',
  `email` varchar(100) DEFAULT NULL COMMENT '电子邮箱',
  `qq` varchar(20) DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(50) DEFAULT NULL COMMENT '微信',
  `fax` varchar(20) DEFAULT NULL COMMENT '传真',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `address` varchar(500) DEFAULT NULL COMMENT '联系地址',
  `remark` text COMMENT '备注信息',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_name` (`name`),
  CONSTRAINT `fk_contact_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='联系人表';

-- 联系人职位变更历史表
CREATE TABLE IF NOT EXISTS `contact_position_history` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `contact_id` bigint(20) NOT NULL COMMENT '联系人ID',
  `old_position` varchar(100) DEFAULT NULL COMMENT '原职位',
  `new_position` varchar(100) DEFAULT NULL COMMENT '新职位',
  `change_type` varchar(50) DEFAULT NULL COMMENT '变更类型（升职、降职、调动等）',
  `change_reason` text COMMENT '变更原因',
  `operator` varchar(50) DEFAULT NULL COMMENT '操作人',
  `change_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '变更时间',
  PRIMARY KEY (`id`),
  KEY `idx_contact_id` (`contact_id`),
  CONSTRAINT `fk_history_contact` FOREIGN KEY (`contact_id`) REFERENCES `contact_person` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='联系人职位变更历史表';

-- 客户类型字典表
CREATE TABLE IF NOT EXISTS `dict_customer_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `type_code` varchar(50) NOT NULL COMMENT '类型编码',
  `type_name` varchar(50) NOT NULL COMMENT '类型名称',
  `description` varchar(200) DEFAULT NULL COMMENT '描述',
  `sort_order` int(11) NOT NULL DEFAULT '0' COMMENT '排序号',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_type_code` (`type_code`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='客户类型字典表';

-- 行业字典表
CREATE TABLE IF NOT EXISTS `dict_industry` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `industry_code` varchar(50) NOT NULL COMMENT '行业编码',
  `industry_name` varchar(50) NOT NULL COMMENT '行业名称',
  `description` varchar(200) DEFAULT NULL COMMENT '描述',
  `sort_order` int(11) NOT NULL DEFAULT '0' COMMENT '排序号',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_industry_code` (`industry_code`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='行业字典表';

-- 插入初始数据

-- 系统管理员用户（密码：admin，已加密）
INSERT INTO `sys_user` (`username`, `password`, `real_name`, `email`, `phone`, `status`) 
VALUES ('admin', '$2a$10$7JB720yubVS6C0f8w7WbCOYz6p9Dkq2wqU8rUvM0aKjKjKjKjKjKj', '系统管理员', 'admin@esmm.com', '13800138000', 1);

-- 客户类型字典数据
INSERT INTO `dict_customer_type` (`type_code`, `type_name`, `description`, `sort_order`, `status`) VALUES
('TYPE_001', '国有企业', '国家所有的企业', 1, 1),
('TYPE_002', '民营企业', '私人投资创办的企业', 2, 1),
('TYPE_003', '外资企业', '外国投资者创办的企业', 3, 1),
('TYPE_004', '合资企业', '中外合资经营的企业', 4, 1),
('TYPE_005', '上市公司', '在证券交易所上市的企业', 5, 1),
('TYPE_006', '初创企业', '成立时间较短的新兴企业', 6, 1);

-- 行业字典数据
INSERT INTO `dict_industry` (`industry_code`, `industry_name`, `description`, `sort_order`, `status`) VALUES
('IND_001', '信息技术', '软件开发、互联网服务等', 1, 1),
('IND_002', '金融服务', '银行、证券、保险等', 2, 1),
('IND_003', '制造业', '各类产品制造', 3, 1),
('IND_004', '房地产', '房地产开发与经营', 4, 1),
('IND_005', '医疗健康', '医疗服务、医药制造', 5, 1),
('IND_006', '教育培训', '教育服务、培训', 6, 1),
('IND_007', '零售贸易', '商品零售与批发', 7, 1),
('IND_008', '物流运输', '货物运输与物流服务', 8, 1),
('IND_009', '餐饮服务', '餐饮与食品服务', 9, 1),
('IND_010', '旅游酒店', '旅游与酒店服务', 10, 1);

-- 示例客户数据
INSERT INTO `customer` (`customer_name`, `customer_type`, `industry`, `customer_level`, `company_size`, `establish_date`, `credit_code`, `phone`, `email`, `province`, `city`, `address`, `info_complete_rate`, `status`) VALUES
('北京科技创新有限公司', '民营企业', '信息技术', 'VIP', '50-100人', '2015-03-15', '91110000123456789X', '010-12345678', 'contact@tech-beijing.com', '北京市', '北京市', '北京市朝阳区建国门外大街1号', 95, 1),
('上海金融投资集团', '国有企业', '金融服务', '重要', '500-1000人', '2000-08-20', '91310000987654321X', '021-87654321', 'info@finance-shanghai.com', '上海市', '上海市', '上海市浦东新区陆家嘴金融中心', 88, 1),
('广州制造有限公司', '合资企业', '制造业', '普通', '200-500人', '2008-11-10', '91440100112233445X', '020-56781234', 'sales@manufacture-gz.com', '广东省', '广州市', '广州市天河区珠江新城', 75, 1);

-- 示例联系人数据
INSERT INTO `contact_person` (`customer_id`, `name`, `gender`, `position`, `department`, `phone`, `mobile`, `email`, `birthday`, `status`) VALUES
(1, '张三', '男', 'CEO', '总经办', '010-12345678', '13900139001', 'zhangsan@tech-beijing.com', '1980-05-15', 1),
(1, '李四', '女', '技术总监', '技术部', '010-12345679', '13900139002', 'lisi@tech-beijing.com', '1985-08-20', 1),
(2, '王五', '男', '总经理', '总经办', '021-87654321', '13800138001', 'wangwu@finance-shanghai.com', '1975-03-10', 1),
(3, '赵六', '男', '销售经理', '销售部', '020-56781234', '13700137001', 'zhaoliu@manufacture-gz.com', '1990-11-25', 1);

-- 示例职位变更历史数据
INSERT INTO `contact_position_history` (`contact_id`, `old_position`, `new_position`, `change_type`, `change_reason`, `operator`) VALUES
(1, '技术经理', 'CEO', '升职', '公司发展需要，提升为CEO', 'admin'),
(2, '高级工程师', '技术总监', '升职', '技术能力突出，带领团队取得优异成绩', 'admin');
