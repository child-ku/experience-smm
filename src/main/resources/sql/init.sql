-- 创建数据库
CREATE DATABASE IF NOT EXISTS `essm-03` DEFAULT CHARACTER SET utf8;
USE `essm-03`;

-- 用户表
CREATE TABLE IF NOT EXISTS `sys_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `real_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- 角色表
CREATE TABLE IF NOT EXISTS `sys_role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  `role_desc` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- 用户角色关联表
CREATE TABLE IF NOT EXISTS `sys_user_role` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `sys_user_role_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `sys_user_role_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 合同表
CREATE TABLE IF NOT EXISTS `contract` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `contract_no` varchar(50) NOT NULL,
  `contract_name` varchar(200) NOT NULL,
  `contract_type` varchar(50) NOT NULL,
  `signing_object` varchar(100) NOT NULL,
  `contract_amount` decimal(15,2) NOT NULL,
  `signing_date` date NOT NULL,
  `effective_date` date NOT NULL,
  `expire_date` date NOT NULL,
  `main_clauses` text,
  `delivery_content` text,
  `service_standard` text,
  `liability` text,
  `status` varchar(50) NOT NULL DEFAULT '草稿',
  `creator_id` int(11) NOT NULL,
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `contract_no` (`contract_no`),
  KEY `creator_id` (`creator_id`),
  CONSTRAINT `contract_ibfk_1` FOREIGN KEY (`creator_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 合同附件表
CREATE TABLE IF NOT EXISTS `contract_attachment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `contract_id` int(11) NOT NULL,
  `file_name` varchar(200) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `upload_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `upload_user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_id` (`contract_id`),
  KEY `upload_user_id` (`upload_user_id`),
  CONSTRAINT `contract_attachment_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`id`),
  CONSTRAINT `contract_attachment_ibfk_2` FOREIGN KEY (`upload_user_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 合同审批表
CREATE TABLE IF NOT EXISTS `contract_approval` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `contract_id` int(11) NOT NULL,
  `approver_id` int(11) NOT NULL,
  `approval_opinion` text,
  `approval_result` varchar(50) NOT NULL,
  `approval_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `approval_order` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_id` (`contract_id`),
  KEY `approver_id` (`approver_id`),
  CONSTRAINT `contract_approval_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract` (`id`),
  CONSTRAINT `contract_approval_ibfk_2` FOREIGN KEY (`approver_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 插入初始角色数据
INSERT INTO `sys_role` (`id`, `role_name`, `role_desc`) VALUES
(1, '系统管理员', '拥有系统所有权限'),
(2, '部门经理', '本部门合同的查看、审批、管理权限'),
(3, '业务人员', '自己创建的合同管理、提交审批'),
(4, '法务人员', '合同法律条款审批权限'),
(5, '财务人员', '合同财务条款、收付款信息管理权限');

-- 插入初始用户数据（密码：admin，加密后：21232f297a57a5a743894a0e4a801fc3）
INSERT INTO `sys_user` (`id`, `username`, `password`, `real_name`, `email`, `phone`, `department`, `status`, `create_time`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', '系统管理员', 'admin@contract.com', '13800138000', 'IT部门', 1, CURRENT_TIMESTAMP);

-- 关联用户角色
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES
(1, 1);