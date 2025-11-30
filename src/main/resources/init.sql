-- 创建数据库
CREATE DATABASE IF NOT EXISTS `essm-08` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `essm-08`;

-- 用户表
CREATE TABLE `user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `salt` varchar(50) DEFAULT NULL COMMENT '密码盐值',
  `real_name` varchar(50) NOT NULL COMMENT '真实姓名',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) DEFAULT NULL COMMENT '电话',
  `department_id` bigint(20) DEFAULT NULL COMMENT '部门ID',
  `position` varchar(50) DEFAULT NULL COMMENT '职位',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_department_id` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 角色表
CREATE TABLE `role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_code` varchar(50) NOT NULL COMMENT '角色编码',
  `role_name` varchar(50) NOT NULL COMMENT '角色名称',
  `description` varchar(200) DEFAULT NULL COMMENT '角色描述',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_code` (`role_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 用户角色关联表
CREATE TABLE `user_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role` (`user_id`,`role_id`),
  KEY `fk_user_role_role_id` (`role_id`),
  CONSTRAINT `fk_user_role_role_id` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_role_user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- 权限表
CREATE TABLE `permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '权限ID',
  `permission_code` varchar(100) NOT NULL COMMENT '权限编码',
  `permission_name` varchar(50) NOT NULL COMMENT '权限名称',
  `description` varchar(200) DEFAULT NULL COMMENT '权限描述',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父权限ID',
  `permission_type` tinyint(1) DEFAULT '1' COMMENT '权限类型：1-菜单，2-按钮',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_permission_code` (`permission_code`),
  KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='权限表';

-- 角色权限关联表
CREATE TABLE `role_permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `permission_id` bigint(20) NOT NULL COMMENT '权限ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_permission` (`role_id`,`permission_id`),
  KEY `fk_role_permission_permission_id` (`permission_id`),
  CONSTRAINT `fk_role_permission_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_role_permission_role_id` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色权限关联表';

-- 部门表
CREATE TABLE `department` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门ID',
  `dept_code` varchar(50) NOT NULL COMMENT '部门编码',
  `dept_name` varchar(100) NOT NULL COMMENT '部门名称',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父部门ID',
  `dept_level` int(11) DEFAULT '1' COMMENT '部门层级',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_dept_code` (`dept_code`),
  KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

-- 培训需求调研表
CREATE TABLE `training_survey` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '调研ID',
  `title` varchar(200) NOT NULL COMMENT '调研标题',
  `description` text COMMENT '调研描述',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `target_departments` varchar(500) DEFAULT NULL COMMENT '目标部门（JSON格式）',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：1-启用，0-禁用',
  `create_by` bigint(20) NOT NULL COMMENT '创建人ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_create_by` (`create_by`),
  KEY `idx_time_range` (`start_time`,`end_time`),
  CONSTRAINT `fk_training_survey_create_by` FOREIGN KEY (`create_by`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='培训需求调研表';

-- 调研问题表
CREATE TABLE `survey_question` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '问题ID',
  `survey_id` bigint(20) NOT NULL COMMENT '调研ID',
  `question_type` varchar(20) NOT NULL COMMENT '问题类型：single_choice-单选，multiple_choice-多选，text-文本，textarea-长文本',
  `question_text` text NOT NULL COMMENT '问题内容',
  `options` text COMMENT '选项（JSON格式）',
  `required` tinyint(1) DEFAULT '0' COMMENT '是否必填：1-是，0-否',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_survey_id` (`survey_id`),
  CONSTRAINT `fk_survey_question_survey_id` FOREIGN KEY (`survey_id`) REFERENCES `training_survey` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='调研问题表';

-- 调研回答表
CREATE TABLE `survey_answer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '回答ID',
  `survey_id` bigint(20) NOT NULL COMMENT '调研ID',
  `question_id` bigint(20) NOT NULL COMMENT '问题ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `answer` text COMMENT '回答内容',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_survey_question_user` (`survey_id`,`question_id`,`user_id`),
  KEY `idx_question_id` (`question_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_survey_answer_question_id` FOREIGN KEY (`question_id`) REFERENCES `survey_question` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_survey_answer_survey_id` FOREIGN KEY (`survey_id`) REFERENCES `training_survey` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_survey_answer_user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='调研回答表';

-- 培训需求表
CREATE TABLE `training_requirement` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '需求ID',
  `title` varchar(200) NOT NULL COMMENT '需求标题',
  `description` text COMMENT '需求描述',
  `training_type` varchar(50) NOT NULL COMMENT '培训类型',
  `training_objective` text COMMENT '培训目标',
  `target_audience` varchar(500) DEFAULT NULL COMMENT '目标受众',
  `expected_duration` int(11) DEFAULT NULL COMMENT '期望培训时长（小时）',
  `priority` varchar(20) DEFAULT 'medium' COMMENT '优先级：high-高，medium-中，low-低',
  `proposer_id` bigint(20) NOT NULL COMMENT '申请人ID',
  `department_id` bigint(20) NOT NULL COMMENT '部门ID',
  `status` varchar(20) DEFAULT 'pending' COMMENT '状态：pending-待审批，approved-已批准，rejected-已拒绝，implemented-已实施',
  `submit_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '提交时间',
  `approve_time` datetime DEFAULT NULL COMMENT '审批时间',
  `approver_id` bigint(20) DEFAULT NULL COMMENT '审批人ID',
  `approve_remark` text COMMENT '审批意见',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_proposer_id` (`proposer_id`),
  KEY `idx_department_id` (`department_id`),
  KEY `idx_status` (`status`),
  KEY `idx_approver_id` (`approver_id`),
  CONSTRAINT `fk_training_requirement_approver_id` FOREIGN KEY (`approver_id`) REFERENCES `user` (`id`),
  CONSTRAINT `fk_training_requirement_department_id` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`),
  CONSTRAINT `fk_training_requirement_proposer_id` FOREIGN KEY (`proposer_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='培训需求表';

-- 培训需求审批记录表
CREATE TABLE `requirement_approval` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '审批记录ID',
  `requirement_id` bigint(20) NOT NULL COMMENT '需求ID',
  `approver_id` bigint(20) NOT NULL COMMENT '审批人ID',
  `approval_status` varchar(20) NOT NULL COMMENT '审批状态：approved-批准，rejected-拒绝',
  `approval_comment` text COMMENT '审批意见',
  `approval_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '审批时间',
  PRIMARY KEY (`id`),
  KEY `idx_requirement_id` (`requirement_id`),
  KEY `idx_approver_id` (`approver_id`),
  CONSTRAINT `fk_requirement_approval_approver_id` FOREIGN KEY (`approver_id`) REFERENCES `user` (`id`),
  CONSTRAINT `fk_requirement_approval_requirement_id` FOREIGN KEY (`requirement_id`) REFERENCES `training_requirement` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='培训需求审批记录表';

-- 插入初始数据

-- 插入管理员用户
INSERT INTO `user` (`username`, `password`, `salt`, `real_name`, `email`, `phone`, `position`, `status`) 
VALUES ('admin', '038bdaf98f2037b31f1e75b5b4c9b21e', 'abc123', '系统管理员', 'admin@essm.com', '13800138000', '系统管理员', 1);

-- 插入角色
INSERT INTO `role` (`role_code`, `role_name`, `description`) VALUES
('ADMIN', '管理员', '系统管理员，拥有所有权限'),
('HR', 'HR', '人力资源部门，负责审批培训需求'),
('EMPLOYEE', '员工', '普通员工，可以提交培训需求');

-- 插入用户角色关联
INSERT INTO `user_role` (`user_id`, `role_id`) VALUES
(1, 1);  -- admin用户分配管理员角色

-- 插入权限
INSERT INTO `permission` (`permission_code`, `permission_name`, `description`, `parent_id`, `permission_type`, `sort_order`) VALUES
('system', '系统管理', '系统管理模块', 0, 1, 1),
('system:user', '用户管理', '用户管理', 1, 1, 1),
('system:user:view', '查看用户', '查看用户列表', 2, 2, 1),
('system:user:add', '添加用户', '添加新用户', 2, 2, 2),
('system:user:edit', '编辑用户', '编辑用户信息', 2, 2, 3),
('system:user:delete', '删除用户', '删除用户', 2, 2, 4),
('system:role', '角色管理', '角色管理', 1, 1, 2),
('system:role:view', '查看角色', '查看角色列表', 7, 2, 1),
('system:role:add', '添加角色', '添加新角色', 7, 2, 2),
('system:role:edit', '编辑角色', '编辑角色信息', 7, 2, 3),
('system:role:delete', '删除角色', '删除角色', 7, 2, 4),
('survey', '需求调研', '需求调研模块', 0, 1, 2),
('survey:view', '查看调研', '查看调研列表', 13, 2, 1),
('survey:add', '创建调研', '创建新的调研', 13, 2, 2),
('survey:edit', '编辑调研', '编辑调研信息', 13, 2, 3),
('survey:delete', '删除调研', '删除调研', 13, 2, 4),
('survey:answer', '填写调研', '填写调研问卷', 13, 2, 5),
('requirement', '需求申报', '需求申报模块', 0, 1, 3),
('requirement:view', '查看需求', '查看需求列表', 19, 2, 1),
('requirement:add', '提交需求', '提交新的培训需求', 19, 2, 2),
('requirement:edit', '编辑需求', '编辑需求信息', 19, 2, 3),
('requirement:delete', '删除需求', '删除需求', 19, 2, 4),
('analysis', '需求分析', '需求分析模块', 0, 1, 4),
('analysis:view', '查看分析', '查看需求分析报告', 25, 2, 1),
('analysis:export', '导出报告', '导出分析报告', 25, 2, 2),
('approval', '需求审批', '需求审批模块', 0, 1, 5),
('approval:view', '查看审批', '查看待审批列表', 28, 2, 1),
('approval:process', '处理审批', '处理审批请求', 28, 2, 2);

-- 插入角色权限关联（管理员拥有所有权限）
INSERT INTO `role_permission` (`role_id`, `permission_id`) 
SELECT 1, id FROM `permission`;

-- 插入部门
INSERT INTO `department` (`dept_code`, `dept_name`, `parent_id`, `dept_level`) VALUES
('ROOT', '总公司', 0, 1),
('HR', '人力资源部', 1, 2),
('IT', '信息技术部', 1, 2),
('FIN', '财务部', 1, 2),
('MKT', '市场部', 1, 2),
('RD', '研发部', 1, 2);

-- 插入HR角色权限（HR可以查看和处理审批）
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES
(2, 19),  -- requirement:view
(2, 28),  -- approval:view
(2, 29),  -- approval:process
(2, 25),  -- analysis:view
(2, 26);  -- analysis:export

-- 插入员工角色权限（员工可以查看和提交需求）
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES
(3, 19),  -- requirement:view
(3, 21),  -- requirement:add
(3, 22),  -- requirement:edit
(3, 13),  -- survey:view
(3, 17);  -- survey:answer