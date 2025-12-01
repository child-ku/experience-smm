-- Create database if not exists
CREATE DATABASE IF NOT EXISTS `essm-11` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `essm-11`;

-- User table
CREATE TABLE IF NOT EXISTS `user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` varchar(20) NOT NULL COMMENT 'admin,安全员,实验人员',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:启用, 0:禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Chemical table
CREATE TABLE IF NOT EXISTS `chemical` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cas_number` varchar(50) NOT NULL COMMENT 'CAS号',
  `chinese_name` varchar(200) NOT NULL COMMENT '中文名称',
  `english_name` varchar(200) DEFAULT NULL COMMENT '英文名称',
  `molecular_formula` varchar(100) DEFAULT NULL COMMENT '分子式',
  `danger_classification` varchar(100) NOT NULL COMMENT '危险性分类',
  `storage_requirements` text COMMENT '存储要求',
  `emergency_plan` text COMMENT '应急处理预案',
  `msds_file_path` varchar(500) DEFAULT NULL COMMENT 'MSDS文件路径',
  `msds_version` varchar(20) DEFAULT NULL COMMENT 'MSDS版本',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cas_number` (`cas_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Supplier table
CREATE TABLE IF NOT EXISTS `supplier` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL COMMENT '供应商名称',
  `contact_person` varchar(50) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `address` varchar(500) DEFAULT NULL COMMENT '地址',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:启用, 0:禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Purchase application table
CREATE TABLE IF NOT EXISTS `purchase_application` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `applicant_id` bigint(20) NOT NULL COMMENT '申请人ID',
  `chemical_id` bigint(20) NOT NULL COMMENT '危化品ID',
  `supplier_id` bigint(20) DEFAULT NULL COMMENT '供应商ID',
  `quantity` decimal(10,2) NOT NULL COMMENT '采购数量',
  `unit` varchar(20) NOT NULL COMMENT '单位',
  `purpose` text COMMENT '用途',
  `status` varchar(20) NOT NULL DEFAULT 'pending' COMMENT 'pending:待审批, approved:已批准, rejected:已拒绝, completed:已完成',
  `safety_officer_approval` tinyint(1) DEFAULT NULL COMMENT '安全员审批',
  `safety_officer_comment` text COMMENT '安全员意见',
  `safety_officer_id` bigint(20) DEFAULT NULL COMMENT '安全员ID',
  `safety_officer_time` datetime DEFAULT NULL COMMENT '安全员审批时间',
  `manager_approval` tinyint(1) DEFAULT NULL COMMENT '负责人审批',
  `manager_comment` text COMMENT '负责人意见',
  `manager_id` bigint(20) DEFAULT NULL COMMENT '负责人ID',
  `manager_time` datetime DEFAULT NULL COMMENT '负责人审批时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `applicant_id` (`applicant_id`),
  KEY `chemical_id` (`chemical_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `purchase_application_ibfk_1` FOREIGN KEY (`applicant_id`) REFERENCES `user` (`id`),
  CONSTRAINT `purchase_application_ibfk_2` FOREIGN KEY (`chemical_id`) REFERENCES `chemical` (`id`),
  CONSTRAINT `purchase_application_ibfk_3` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Inventory table
CREATE TABLE IF NOT EXISTS `inventory` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `chemical_id` bigint(20) NOT NULL COMMENT '危化品ID',
  `batch_number` varchar(100) NOT NULL COMMENT '批次号',
  `quantity` decimal(10,2) NOT NULL COMMENT '库存数量',
  `unit` varchar(20) NOT NULL COMMENT '单位',
  `expiry_date` date DEFAULT NULL COMMENT '有效期',
  `storage_location` varchar(200) DEFAULT NULL COMMENT '存储位置',
  `supplier_id` bigint(20) DEFAULT NULL COMMENT '供应商ID',
  `purchase_application_id` bigint(20) DEFAULT NULL COMMENT '采购申请ID',
  `qr_code_path` varchar(500) DEFAULT NULL COMMENT '二维码路径',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `chemical_id` (`chemical_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `purchase_application_id` (`purchase_application_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`chemical_id`) REFERENCES `chemical` (`id`),
  CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`),
  CONSTRAINT `inventory_ibfk_3` FOREIGN KEY (`purchase_application_id`) REFERENCES `purchase_application` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert initial admin user (password: admin, hashed with MD5)
INSERT INTO `user` (`username`, `password`, `name`, `email`, `phone`, `role`, `status`) VALUES
('admin', '21232f297a57a5a743894a0e4a801fc3', '系统管理员', 'admin@example.com', '13800138000', 'admin', 1);

-- Insert some sample data
INSERT INTO `chemical` (`cas_number`, `chinese_name`, `english_name`, `molecular_formula`, `danger_classification`, `storage_requirements`, `emergency_plan`) VALUES
('7664-41-7', '氨水', 'Ammonia solution', 'NH3·H2O', '腐蚀', '储存于阴凉、通风的库房。远离火种、热源。库温不宜超过32℃，相对湿度不超过80%。保持容器密封。', '泄漏：迅速撤离泄漏污染区人员至安全区，并进行隔离，严格限制出入。建议应急处理人员戴自给正压式呼吸器，穿防酸碱工作服。不要直接接触泄漏物。尽可能切断泄漏源。小量泄漏：用砂土、蛭石或其它惰性材料吸收。也可以用大量水冲洗，洗水稀释后放入废水系统。大量泄漏：构筑围堤或挖坑收容。用泵转移至槽车或专用收集器内，回收或运至废物处理场所处置。'),
('7732-18-5', '水', 'Water', 'H2O', '无', '常温储存', '无特殊应急处理');

INSERT INTO `supplier` (`name`, `contact_person`, `contact_phone`, `address`) VALUES
('北京化学试剂公司', '张三', '13900139000', '北京市海淀区中关村'),
('上海试剂厂', '李四', '13800138001', '上海市浦东新区张江高科技园区');
