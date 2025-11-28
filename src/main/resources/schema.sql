-- Create Database if not exists
CREATE DATABASE IF NOT EXISTS essm-05 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE essm-05;

-- User Table
CREATE TABLE IF NOT EXISTS `sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `real_name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) DEFAULT NULL COMMENT '电话',
  `status` tinyint(4) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- Initial Admin User (password: admin, encrypted with MD5)
INSERT INTO `sys_user` (`username`, `password`, `real_name`, `email`, `phone`, `status`) 
VALUES ('admin', '21232f297a57a5a743894a0e4a801fc3', '系统管理员', 'admin@esmm.com', '13800138000', 1);

-- Customer Table
CREATE TABLE IF NOT EXISTS `customer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(100) NOT NULL COMMENT '客户名称',
  `customer_type` varchar(20) DEFAULT NULL COMMENT '客户类型',
  `industry` varchar(50) DEFAULT NULL COMMENT '行业',
  `scale` varchar(20) DEFAULT NULL COMMENT '规模',
  `level` varchar(10) DEFAULT '普通' COMMENT '客户等级：VIP、重要、普通',
  `contact_person` varchar(50) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `website` varchar(100) DEFAULT NULL COMMENT '网站',
  `province` varchar(50) DEFAULT NULL COMMENT '省份',
  `city` varchar(50) DEFAULT NULL COMMENT '城市',
  `address` varchar(200) DEFAULT NULL COMMENT '详细地址',
  `zip_code` varchar(10) DEFAULT NULL COMMENT '邮政编码',
  `tax_number` varchar(50) DEFAULT NULL COMMENT '税号',
  `bank_info` varchar(200) DEFAULT NULL COMMENT '银行信息',
  `description` text COMMENT '客户描述',
  `info_complete_rate` int(11) DEFAULT '0' COMMENT '信息完整度(%)',
  `status` tinyint(4) DEFAULT '1' COMMENT '状态：1-正常，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_name` (`customer_name`),
  KEY `idx_level` (`level`),
  KEY `idx_industry` (`industry`),
  KEY `idx_province` (`province`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户表';

-- Contact Person Table
CREATE TABLE IF NOT EXISTS `contact_person` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) NOT NULL COMMENT '客户ID',
  `name` varchar(50) NOT NULL COMMENT '联系人姓名',
  `position` varchar(50) DEFAULT NULL COMMENT '职位',
  `department` varchar(50) DEFAULT NULL COMMENT '部门',
  `phone` varchar(20) NOT NULL COMMENT '联系电话',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `gender` tinyint(4) DEFAULT NULL COMMENT '性别：1-男，2-女',
  `qq` varchar(20) DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(50) DEFAULT NULL COMMENT '微信',
  `remark` text COMMENT '备注',
  `is_primary` tinyint(4) DEFAULT '0' COMMENT '是否主联系人：1-是，0-否',
  `status` tinyint(4) DEFAULT '1' COMMENT '状态：1-正常，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_name` (`name`),
  CONSTRAINT `fk_contact_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='联系人表';

-- Contact Position History Table
CREATE TABLE IF NOT EXISTS `contact_position_history` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `contact_id` bigint(20) NOT NULL COMMENT '联系人ID',
  `old_position` varchar(50) DEFAULT NULL COMMENT '原职位',
  `new_position` varchar(50) NOT NULL COMMENT '新职位',
  `change_reason` varchar(200) DEFAULT NULL COMMENT '变更原因',
  `change_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '变更时间',
  `operator` varchar(50) DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`),
  KEY `idx_contact_id` (`contact_id`),
  CONSTRAINT `fk_history_contact` FOREIGN KEY (`contact_id`) REFERENCES `contact_person` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='联系人职位变更历史表';

-- Customer Type Dictionary Table
CREATE TABLE IF NOT EXISTS `dict_customer_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type_code` varchar(20) NOT NULL COMMENT '类型编码',
  `type_name` varchar(50) NOT NULL COMMENT '类型名称',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `status` tinyint(4) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_type_code` (`type_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户类型字典表';

-- Industry Dictionary Table
CREATE TABLE IF NOT EXISTS `dict_industry` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `industry_code` varchar(20) NOT NULL COMMENT '行业编码',
  `industry_name` varchar(50) NOT NULL COMMENT '行业名称',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `status` tinyint(4) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_industry_code` (`industry_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='行业字典表';

-- Initial Dictionary Data
INSERT INTO `dict_customer_type` (`type_code`, `type_name`, `sort_order`) VALUES 
('ENTERPRISE', '企业客户', 1),
('GOVERNMENT', '政府客户', 2),
('INSTITUTION', '事业单位', 3),
('INDIVIDUAL', '个人客户', 4);

INSERT INTO `dict_industry` (`industry_code`, `industry_name`, `sort_order`) VALUES 
('IT', '信息技术', 1),
('FINANCE', '金融', 2),
('MANUFACTURING', '制造业', 3),
('RETAIL', '零售', 4),
('EDUCATION', '教育', 5),
('HEALTHCARE', '医疗', 6),
('CONSTRUCTION', '建筑', 7),
('TRANSPORTATION', '交通运输', 8),
('MEDIA', '媒体', 9),
('OTHER', '其他', 10);
