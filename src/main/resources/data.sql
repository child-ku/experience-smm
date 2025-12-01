-- 创建数据库
CREATE DATABASE IF NOT EXISTS essm-14 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE essm-14;

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `real_name` varchar(50) DEFAULT NULL,
  `role` varchar(20) DEFAULT 'user',
  `status` tinyint(1) DEFAULT 1,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_unique` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 古籍档案表
CREATE TABLE IF NOT EXISTS `ancient_book` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `author` varchar(100) DEFAULT NULL,
  `version` varchar(50) DEFAULT NULL,
  `year` varchar(50) DEFAULT NULL,
  `format` varchar(100) DEFAULT NULL,
  `size` varchar(50) DEFAULT NULL,
  `preservation_status` varchar(50) DEFAULT NULL,
  `restoration_history` text,
  `cultural_level` varchar(20) DEFAULT '普通古籍',
  `digital_status` varchar(20) DEFAULT '待数字化',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 采集方案表
CREATE TABLE IF NOT EXISTS `collection_plan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `book_id` bigint(20) NOT NULL,
  `resolution` varchar(20) DEFAULT NULL,
  `color_mode` varchar(20) DEFAULT NULL,
  `light_requirement` text,
  `description` text,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `book_id_fk` (`book_id`),
  CONSTRAINT `book_id_fk` FOREIGN KEY (`book_id`) REFERENCES `ancient_book` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 采集设备表
CREATE TABLE IF NOT EXISTS `collection_device` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `model` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT '空闲',
  `description` text,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 采集任务表
CREATE TABLE IF NOT EXISTS `collection_task` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `plan_id` bigint(20) NOT NULL,
  `device_id` bigint(20) DEFAULT NULL,
  `technician_id` bigint(20) DEFAULT NULL,
  `status` varchar(20) DEFAULT '未开始',
  `progress` int(11) DEFAULT 0,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `description` text,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `plan_id_fk` (`plan_id`),
  KEY `device_id_fk` (`device_id`),
  KEY `technician_id_fk` (`technician_id`),
  CONSTRAINT `plan_id_fk` FOREIGN KEY (`plan_id`) REFERENCES `collection_plan` (`id`),
  CONSTRAINT `device_id_fk` FOREIGN KEY (`device_id`) REFERENCES `collection_device` (`id`),
  CONSTRAINT `technician_id_fk` FOREIGN KEY (`technician_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 原始图像表
CREATE TABLE IF NOT EXISTS `raw_image` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `task_id` bigint(20) NOT NULL,
  `file_name` varchar(200) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `upload_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `backup_status` varchar(20) DEFAULT '未备份',
  PRIMARY KEY (`id`),
  KEY `task_id_fk` (`task_id`),
  CONSTRAINT `task_id_fk` FOREIGN KEY (`task_id`) REFERENCES `collection_task` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入管理员用户
INSERT INTO `user` (`username`, `password`, `real_name`, `role`, `status`) VALUES ('admin', 'admin', '系统管理员', 'admin', 1);

-- 插入示例古籍数据
INSERT INTO `ancient_book` (`title`, `author`, `version`, `year`, `format`, `size`, `preservation_status`, `cultural_level`, `digital_status`) VALUES 
('论语译注', '孔子', '中华书局2017年版', '春秋时期', '线装', '21cm×14cm', '良好', '一级文物', '待数字化'),
('史记', '司马迁', '中华书局2013年版', '西汉', '平装', '24cm×17cm', '较好', '一级文物', '采集中'),
('资治通鉴', '司马光', '中华书局2011年版', '北宋', '精装', '26cm×19cm', '一般', '二级文物', '处理中');

-- 插入示例采集设备数据
INSERT INTO `collection_device` (`name`, `type`, `model`, `status`) VALUES 
('专业扫描仪1', '扫描设备', 'Epson Perfection V850 Pro', '空闲'),
('专业扫描仪2', '扫描设备', 'Canon CanoScan 9000F Mark II', '使用中'),
('专业相机1', '拍摄设备', 'Nikon D850', '空闲');
