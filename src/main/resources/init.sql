-- 创建数据库
CREATE DATABASE IF NOT EXISTS `essm-04` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `essm-04`;

-- 部门表
CREATE TABLE IF NOT EXISTS `department` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL COMMENT '部门名称',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '部门描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码',
  `real_name` VARCHAR(50) NOT NULL COMMENT '真实姓名',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '电话',
  `department_id` INT(11) DEFAULT NULL COMMENT '所属部门',
  `role` VARCHAR(20) NOT NULL COMMENT '角色：admin, manager, employee, warehouse',
  `status` TINYINT(1) DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  FOREIGN KEY (`department_id`) REFERENCES `department`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 资产分类表
CREATE TABLE IF NOT EXISTS `asset_category` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '分类描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资产分类表';

-- 供应商表
CREATE TABLE IF NOT EXISTS `supplier` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL COMMENT '供应商名称',
  `contact_person` VARCHAR(50) DEFAULT NULL COMMENT '联系人',
  `contact_phone` VARCHAR(20) DEFAULT NULL COMMENT '联系电话',
  `address` VARCHAR(200) DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='供应商表';

-- 资产表
CREATE TABLE IF NOT EXISTS `asset` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL COMMENT '资产名称',
  `category_id` INT(11) NOT NULL COMMENT '资产分类',
  `specification` VARCHAR(100) DEFAULT NULL COMMENT '规格型号',
  `purchase_date` DATE NOT NULL COMMENT '购买日期',
  `price` DECIMAL(10,2) NOT NULL COMMENT '购买价格',
  `supplier_id` INT(11) DEFAULT NULL COMMENT '供应商',
  `department_id` INT(11) DEFAULT NULL COMMENT '使用部门',
  `user_id` INT(11) DEFAULT NULL COMMENT '使用人',
  `status` VARCHAR(20) NOT NULL COMMENT '状态：available-可用，used-已领用，maintenance-维修中，discarded-已报废',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '资产描述',
  `create_time` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  FOREIGN KEY (`category_id`) REFERENCES `asset_category`(`id`),
  FOREIGN KEY (`supplier_id`) REFERENCES `supplier`(`id`),
  FOREIGN KEY (`department_id`) REFERENCES `department`(`id`),
  FOREIGN KEY (`user_id`) REFERENCES `user`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资产表';

-- 领用申请表
CREATE TABLE IF NOT EXISTS `领用_application` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `asset_id` INT(11) NOT NULL COMMENT '资产ID',
  `applicant_id` INT(11) NOT NULL COMMENT '申请人ID',
  `apply_date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '申请日期',
  `reason` VARCHAR(200) NOT NULL COMMENT '领用事由',
  `expected_use_time` INT(11) DEFAULT NULL COMMENT '预计使用时间（天）',
  `status` VARCHAR(20) NOT NULL COMMENT '状态：pending-待审批，approved-已审批，rejected-已拒绝，issued-已发放',
  `approver_id` INT(11) DEFAULT NULL COMMENT '审批人ID',
  `approve_date` TIMESTAMP NULL DEFAULT NULL COMMENT '审批日期',
  `approve_comment` VARCHAR(200) DEFAULT NULL COMMENT '审批意见',
  `issuer_id` INT(11) DEFAULT NULL COMMENT '发放人ID',
  `issue_date` TIMESTAMP NULL DEFAULT NULL COMMENT '发放日期',
  PRIMARY KEY (`id`),
  FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`),
  FOREIGN KEY (`applicant_id`) REFERENCES `user`(`id`),
  FOREIGN KEY (`approver_id`) REFERENCES `user`(`id`),
  FOREIGN KEY (`issuer_id`) REFERENCES `user`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='领用申请表';

-- 资产历史记录表
CREATE TABLE IF NOT EXISTS `asset_history` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `asset_id` INT(11) NOT NULL COMMENT '资产ID',
  `operation_type` VARCHAR(20) NOT NULL COMMENT '操作类型：create, update, apply, approve, issue, return',
  `operator_id` INT(11) NOT NULL COMMENT '操作人ID',
  `operation_date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '操作日期',
  `description` VARCHAR(200) DEFAULT NULL COMMENT '操作描述',
  PRIMARY KEY (`id`),
  FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`),
  FOREIGN KEY (`operator_id`) REFERENCES `user`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资产历史记录表';

-- 插入初始数据
-- 部门数据
INSERT INTO `department` (`name`, `description`) VALUES
('技术部', '负责公司技术开发和维护'),
('财务部', '负责公司财务管理'),
('行政部', '负责公司行政管理'),
('销售部', '负责公司产品销售');

-- 用户数据（密码使用MD5加密，admin的密码是admin）
INSERT INTO `user` (`username`, `password`, `real_name`, `email`, `phone`, `department_id`, `role`, `status`) VALUES
('admin', '21232f297a57a5a743894a0e4a801fc3', '系统管理员', 'admin@essm.com', '13800138000', NULL, 'admin', 1),
('manager_tech', 'e10adc3949ba59abbe56e057f20f883e', '技术部经理', 'manager_tech@essm.com', '13800138001', 1, 'manager', 1),
('employee_tech1', 'e10adc3949ba59abbe56e057f20f883e', '技术部员工1', 'employee_tech1@essm.com', '13800138002', 1, 'employee', 1),
('warehouse', 'e10adc3949ba59abbe56e057f20f883e', '仓库管理员', 'warehouse@essm.com', '13800138003', 3, 'warehouse', 1);

-- 资产分类数据
INSERT INTO `asset_category` (`name`, `description`) VALUES
('电脑设备', '包括台式电脑、笔记本电脑等'),
('办公家具', '包括办公桌、椅子、文件柜等'),
('办公设备', '包括打印机、复印机、扫描仪等'),
('电子设备', '包括手机、平板、相机等');

-- 供应商数据
INSERT INTO `supplier` (`name`, `contact_person`, `contact_phone`, `address`) VALUES
('联想供应商', '张三', '13900139000', '北京市海淀区'),
('惠普供应商', '李四', '13900139001', '上海市浦东新区'),
('宜家供应商', '王五', '13900139002', '广州市天河区');

-- 资产数据
INSERT INTO `asset` (`name`, `category_id`, `specification`, `purchase_date`, `price`, `supplier_id`, `department_id`, `user_id`, `status`, `description`) VALUES
('联想台式电脑', 1, 'ThinkCentre M710t', '2023-01-15', 4500.00, 1, NULL, NULL, 'available', '配置：i5-10400, 8G, 256G SSD'),
('惠普笔记本电脑', 1, 'EliteBook 840 G8', '2023-02-20', 6800.00, 2, NULL, NULL, 'available', '配置：i7-1165G7, 16G, 512G SSD'),
('惠普打印机', 3, 'LaserJet Pro M404n', '2023-03-10', 1200.00, 2, 3, NULL, 'available', '黑白激光打印机'),
('办公椅', 2, '宜家职员椅', '2023-04-05', 500.00, 3, NULL, NULL, 'available', '人体工学设计');
