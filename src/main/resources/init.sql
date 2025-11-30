-- 创建数据库
CREATE DATABASE IF NOT EXISTS essm_08 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用数据库
USE essm_08;

-- 创建培训需求表
CREATE TABLE IF NOT EXISTS training_demand (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '需求ID',
    demand_type VARCHAR(50) NOT NULL COMMENT '需求类型',
    department VARCHAR(100) NOT NULL COMMENT '部门',
    employee_name VARCHAR(100) NOT NULL COMMENT '员工姓名',
    employee_id VARCHAR(50) NOT NULL COMMENT '员工ID',
    training_topic VARCHAR(200) NOT NULL COMMENT '培训主题',
    training_content TEXT NOT NULL COMMENT '培训内容',
    training_purpose TEXT NOT NULL COMMENT '培训目的',
    expected_effect TEXT NOT NULL COMMENT '预期效果',
    proposed_time DATETIME NOT NULL COMMENT '提交时间',
    status VARCHAR(20) NOT NULL DEFAULT '待审批' COMMENT '状态',
    approval_comment TEXT COMMENT '审批意见',
    approved_time DATETIME COMMENT '审批时间',
    INDEX idx_status (status),
    INDEX idx_department (department),
    INDEX idx_employee_id (employee_id)
) COMMENT '培训需求表';

-- 创建用户表（用于Shiro认证）
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    role VARCHAR(50) NOT NULL COMMENT '角色'
) COMMENT '用户表';

-- 插入初始用户数据
INSERT INTO users (username, password, role) VALUES 
('admin', 'admin', '管理员'),
('user1', 'user1', '普通用户'),
('user2', 'user2', '普通用户');

-- 插入初始培训需求数据
INSERT INTO training_demand (demand_type, department, employee_name, employee_id, training_topic, training_content, training_purpose, expected_effect, proposed_time, status, approval_comment, approved_time) VALUES 
('个人需求', '技术部', '张三', 'EMP001', 'Java高级特性', '深入学习Java 8及以上版本的高级特性，包括Lambda表达式、Stream API、Optional等', '提升Java编程技能，提高代码质量和开发效率', '能够熟练使用Java高级特性进行开发，提高项目开发效率', '2023-01-15 10:30:00', '待审批', NULL, NULL),
('部门需求', '市场部', '李四', 'EMP002', '市场营销策略', '学习最新的市场营销策略和方法，包括数字营销、社交媒体营销等', '提升市场部员工的营销能力，提高公司市场份额', '能够制定有效的市场营销策略，提高公司产品的市场占有率', '2023-01-16 14:20:00', '已批准', '同意该培训需求，建议安排在2月份进行', '2023-01-17 09:15:00'),
('个人需求', '销售部', '王五', 'EMP003', '销售技巧', '学习先进的销售技巧和方法，包括客户沟通、谈判技巧等', '提升销售能力，提高销售业绩', '能够有效地与客户沟通，提高销售成功率', '2023-01-18 16:45:00', '已拒绝', '公司目前暂无销售培训预算，建议延后申请', '2023-01-19 11:30:00');

-- 创建培训需求分析表
CREATE TABLE IF NOT EXISTS demand_analysis (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '分析ID',
    analysis_date DATE NOT NULL COMMENT '分析日期',
    total_demand INT NOT NULL COMMENT '总需求数',
    approved_demand INT NOT NULL COMMENT '已批准需求数',
    rejected_demand INT NOT NULL COMMENT '已拒绝需求数',
    pending_demand INT NOT NULL COMMENT '待审批需求数',
    analysis_report TEXT COMMENT '分析报告'
) COMMENT '培训需求分析表';

-- 插入初始分析数据
INSERT INTO demand_analysis (analysis_date, total_demand, approved_demand, rejected_demand, pending_demand, analysis_report) VALUES 
('2023-01-31', 3, 1, 1, 1, '本月共收到3个培训需求，其中1个已批准，1个已拒绝，1个待审批。技术部和销售部各有1个个人需求，市场部有1个部门需求。');
