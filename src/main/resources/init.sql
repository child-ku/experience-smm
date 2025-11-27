-- 创建数据库
CREATE DATABASE IF NOT EXISTS `essm-04` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `essm-04`;

-- 用户表
CREATE TABLE IF NOT EXISTS `sys_user` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码',
  `name` VARCHAR(50) NOT NULL COMMENT '真实姓名',
  `department` VARCHAR(100) DEFAULT NULL COMMENT '部门',
  `role` VARCHAR(20) NOT NULL COMMENT '角色：admin, manager, employee, warehouse',
  `status` INT(1) DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_unique` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 资产分类表
CREATE TABLE IF NOT EXISTS `asset_category` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL COMMENT '分类名称',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资产分类表';

-- 资产信息表
CREATE TABLE IF NOT EXISTS `asset_info` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `asset_name` VARCHAR(100) NOT NULL COMMENT '资产名称',
  `category_id` INT(11) NOT NULL COMMENT '分类ID',
  `specification` VARCHAR(100) DEFAULT NULL COMMENT '规格型号',
  `purchase_date` DATE NOT NULL COMMENT '购买日期',
  `price` DECIMAL(10,2) NOT NULL COMMENT '价格',
  `supplier` VARCHAR(100) DEFAULT NULL COMMENT '供应商',
  `department_id` INT(11) DEFAULT NULL COMMENT '使用部门ID',
  `status` VARCHAR(20) NOT NULL COMMENT '状态：available-可用，used-已领用，maintain-维修中，discard-已报废',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '描述',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id_fk` (`category_id`),
  KEY `department_id_fk` (`department_id`),
  CONSTRAINT `category_id_fk` FOREIGN KEY (`category_id`) REFERENCES `asset_category` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资产信息表';

-- 领用申请表
CREATE TABLE IF NOT EXISTS `asset_apply` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `asset_id` INT(11) NOT NULL COMMENT '资产ID',
  `applicant_id` INT(11) NOT NULL COMMENT '申请人ID',
  `apply_reason` VARCHAR(200) NOT NULL COMMENT '领用事由',
  `expected_use_time` DATE NOT NULL COMMENT '预计使用时间',
  `apply_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
  `approver_id` INT(11) DEFAULT NULL COMMENT '审批人ID',
  `approve_time` DATETIME DEFAULT NULL COMMENT '审批时间',
  `approve_status` VARCHAR(20) DEFAULT 'pending' COMMENT '审批状态：pending-待审批，approved-已批准，rejected-已拒绝',
  `approve_comment` VARCHAR(200) DEFAULT NULL COMMENT '审批意见',
  `issuer_id` INT(11) DEFAULT NULL COMMENT '发放人ID',
  `issue_time` DATETIME DEFAULT NULL COMMENT '发放时间',
  PRIMARY KEY (`id`),
  KEY `asset_id_fk` (`asset_id`),
  KEY `applicant_id_fk` (`applicant_id`),
  KEY `approver_id_fk` (`approver_id`),
  KEY `issuer_id_fk` (`issuer_id`),
  CONSTRAINT `asset_id_fk` FOREIGN KEY (`asset_id`) REFERENCES `asset_info` (`id`),
  CONSTRAINT `applicant_id_fk` FOREIGN KEY (`applicant_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `approver_id_fk` FOREIGN KEY (`approver_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `issuer_id_fk` FOREIGN KEY (`issuer_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='领用申请表';

-- 资产操作历史表
CREATE TABLE IF NOT EXISTS `asset_history` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `asset_id` INT(11) NOT NULL COMMENT '资产ID',
  `operation_type` VARCHAR(50) NOT NULL COMMENT '操作类型',
  `operator_id` INT(11) NOT NULL COMMENT '操作人ID',
  `operation_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '操作描述',
  PRIMARY KEY (`id`),
  KEY `asset_id_history_fk` (`asset_id`),
  KEY `operator_id_fk` (`operator_id`),
  CONSTRAINT `asset_id_history_fk` FOREIGN KEY (`asset_id`) REFERENCES `asset_info` (`id`),
  CONSTRAINT `operator_id_fk` FOREIGN KEY (`operator_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资产操作历史表';

-- 初始化系统管理员账号
INSERT INTO `sys_user` (`username`, `password`, `name`, `department`, `role`, `status`) 
VALUES ('admin', '21232f297a57a5a743894a0e4a801fc3', '系统管理员', 'IT部门', 'admin', 1);

-- 初始化资产分类数据
INSERT INTO `asset_category` (`name`, `description`) VALUES 
('办公设备', '电脑、打印机、复印机等办公设备'),
('办公家具', '办公桌、椅子、文件柜等家具'),
('电子设备', '手机、平板、相机等电子设备'),
('交通工具', '汽车、电动车等交通工具'),
('房屋建筑', '办公楼、仓库等建筑物'),
('其他', '无法归类的其他资产');

-- 初始化示例用户数据
INSERT INTO `sys_user` (`username`, `password`, `name`, `department`, `role`, `status`) 
VALUES 
('manager1', 'e10adc3949ba59abbe56e057f20f883e', '张经理', '技术部', 'manager', 1),
('manager2', 'e10adc3949ba59abbe56e057f20f883e', '李经理', '市场部', 'manager', 1),
('employee1', 'e10adc3949ba59abbe56e057f20f883e', '王员工', '技术部', 'employee', 1),
('employee2', 'e10adc3949ba59abbe56e057f20f883e', '赵员工', '市场部', 'employee', 1),
('warehouse', 'e10adc3949ba59abbe56e057f20f883e', '刘仓库', '仓库', 'warehouse', 1);

-- 初始化示例资产数据
INSERT INTO `asset_info` (`asset_name`, `category_id`, `specification`, `purchase_date`, `price`, `supplier`, `department_id`, `status`, `description`) 
VALUES 
('联想笔记本电脑', 1, 'ThinkPad X1 Carbon', '2023-05-10', 8999.00, '联想科技', NULL, 'available', '高性能商务笔记本'),
('惠普打印机', 1, 'HP LaserJet Pro M404dn', '2023-03-15', 2499.00, '惠普科技', NULL, 'available', '黑白激光打印机'),
('办公桌椅套装', 2, '标准职员桌+人体工学椅', '2023-01-20', 1299.00, '宜家家居', NULL, 'available', '办公家具套装'),
('iPhone 14 Pro', 3, '256GB 深空黑色', '2023-09-20', 7999.00, '苹果公司', NULL, 'available', '智能手机'),
('戴尔台式电脑', 1, 'OptiPlex 7010', '2023-06-05', 4599.00, '戴尔科技', 3, 'used', '技术部办公电脑');