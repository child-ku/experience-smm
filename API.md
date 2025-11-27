# API 文档

本文档详细介绍了合同管理系统的所有API接口。

## 基础信息

- **基础URL**: http://localhost:8080
- **请求格式**: JSON
- **响应格式**: JSON
- **认证方式**: Session

## 错误码

| 错误码 | 描述 |
|--------|------|
| 200 | 成功 |
| 400 | 请求参数错误 |
| 401 | 未登录 |
| 403 | 权限不足 |
| 500 | 服务器内部错误 |

## 接口列表

### 1. 用户登录

**接口地址**: /login
**请求方式**: POST
**请求参数**:
```json
{
    "username": "string",
    "password": "string",
    "rememberMe": "boolean"
}
```

**响应示例**:
```json
{
    "code": 200,
    "message": "登录成功",
    "data": {
        "id": 1,
        "username": "admin",
        "name": "管理员",
        "email": "admin@contract.com",
        "phone": "13800138000",
        "department": "技术部",
        "role": "admin"
    }
}
```

### 2. 用户登出

**接口地址**: /logout
**请求方式**: GET

**响应示例**:
```json
{
    "code": 200,
    "message": "登出成功"
}
```

### 3. 获取当前用户信息

**接口地址**: /user/info
**请求方式**: GET

**响应示例**:
```json
{
    "code": 200,
    "message": "获取成功",
    "data": {
        "id": 1,
        "username": "admin",
        "name": "管理员",
        "email": "admin@contract.com",
        "phone": "13800138000",
        "department": "技术部",
        "role": "admin",
        "permissions": [
            "contract:list",
            "contract:add",
            "contract:edit",
            "contract:delete",
            "contract:approve"
        ]
    }
}
```

### 4. 获取合同列表

**接口地址**: /contract/list
**请求方式**: GET
**请求参数**:
- page: 页码（默认1）
- size: 每页条数（默认10）
- status: 合同状态（可选）
- contractName: 合同名称（可选）
- counterparty: 签约对象（可选）

**响应示例**:
```json
{
    "code": 200,
    "message": "获取成功",
    "data": {
        "total": 100,
        "pages": 10,
        "list": [
            {
                "id": 1,
                "contractNo": "HT20240001",
                "contractName": "技术服务合同",
                "contractType": "技术服务",
                "counterparty": "某科技公司",
                "amount": 50000.00,
                "signDate": "2024-01-15",
                "effectiveDate": "2024-02-01",
                "expireDate": "2025-01-31",
                "status": "已生效",
                "creator": {
                    "id": 2,
                    "name": "张三",
                    "department": "技术部"
                },
                "createTime": "2024-01-15 10:30:00"
            }
        ]
    }
}
```

### 5. 获取合同详情

**接口地址**: /contract/{id}
**请求方式**: GET
**路径参数**:
- id: 合同ID

**响应示例**:
```json
{
    "code": 200,
    "message": "获取成功",
    "data": {
        "id": 1,
        "contractNo": "HT20240001",
        "contractName": "技术服务合同",
        "contractType": "技术服务",
        "counterparty": "某科技公司",
        "amount": 50000.00,
        "signDate": "2024-01-15",
        "effectiveDate": "2024-02-01",
        "expireDate": "2025-01-31",
        "status": "已生效",
        "mainClauses": "合同主要条款...",
        "deliveryContent": "交付内容...",
        "serviceStandard": "服务标准...",
        "liability": "违约责任...",
        "creator": {
            "id": 2,
            "name": "张三",
            "department": "技术部"
        },
        "attachments": [
            {
                "id": 1,
                "fileName": "contract.pdf",
                "originalFilename": "技术服务合同.pdf",
                "fileSize": 1024000,
                "uploader": {
                    "id": 2,
                    "name": "张三"
                },
                "uploadTime": "2024-01-15 11:00:00"
            }
        ],
        "approvals": [
            {
                "id": 1,
                "approver": {
                    "id": 3,
                    "name": "李四",
                    "department": "市场部"
                },
                "result": "通过",
                "comment": "同意",
                "approvalDate": "2024-01-16 09:30:00"
            }
        ],
        "createTime": "2024-01-15 10:30:00",
        "updateTime": "2024-01-16 09:30:00"
    }
}
```

### 6. 创建合同

**接口地址**: /contract/add
**请求方式**: POST
**请求参数**:
```json
{
    "contractNo": "string",
    "contractName": "string",
    "contractType": "string",
    "counterparty": "string",
    "amount": "number",
    "signDate": "string",
    "effectiveDate": "string",
    "expireDate": "string",
    "mainClauses": "string",
    "deliveryContent": "string",
    "serviceStandard": "string",
    "liability": "string"
}
```

**响应示例**:
```json
{
    "code": 200,
    "message": "创建成功",
    "data": {
        "id": 1
    }
}
```

### 7. 更新合同

**接口地址**: /contract/edit/{id}
**请求方式**: POST
**路径参数**:
- id: 合同ID

**请求参数**:
```json
{
    "contractNo": "string",
    "contractName": "string",
    "contractType": "string",
    "counterparty": "string",
    "amount": "number",
    "signDate": "string",
    "effectiveDate": "string",
    "expireDate": "string",
    "mainClauses": "string",
    "deliveryContent": "string",
    "serviceStandard": "string",
    "liability": "string"
}
```

**响应示例**:
```json
{
    "code": 200,
    "message": "更新成功"
}
```

### 8. 删除合同

**接口地址**: /contract/delete/{id}
**请求方式**: GET
**路径参数**:
- id: 合同ID

**响应示例**:
```json
{
    "code": 200,
    "message": "删除成功"
}
```

### 9. 提交审批

**接口地址**: /contract/submit/{id}
**请求方式**: GET
**路径参数**:
- id: 合同ID

**响应示例**:
```json
{
    "code": 200,
    "message": "提交成功"
}
```

### 10. 审批合同

**接口地址**: /contract/approve/{id}
**请求方式**: POST
**路径参数**:
- id: 合同ID

**请求参数**:
```json
{
    "result": "string", // 通过/拒绝
    "comment": "string"
}
```

**响应示例**:
```json
{
    "code": 200,
    "message": "审批成功"
}
```

### 11. 上传附件

**接口地址**: /contract/upload/{id}
**请求方式**: POST
**路径参数**:
- id: 合同ID

**请求参数**:
- file: 文件（multipart/form-data）

**响应示例**:
```json
{
    "code": 200,
    "message": "上传成功",
    "data": {
        "id": 1,
        "fileName": "contract.pdf",
        "originalFilename": "技术服务合同.pdf",
        "fileSize": 1024000
    }
}
```

### 12. 下载附件

**接口地址**: /contract/download/{id}
**请求方式**: GET
**路径参数**:
- id: 附件ID

**响应**: 文件流

### 13. 删除附件

**接口地址**: /contract/deleteAttachment/{id}
**请求方式**: GET
**路径参数**:
- id: 附件ID

**响应示例**:
```json
{
    "code": 200,
    "message": "删除成功"
}
```

### 14. 获取合同统计

**接口地址**: /contract/statistics
**请求方式**: GET

**响应示例**:
```json
{
    "code": 200,
    "message": "获取成功",
    "data": {
        "total": 100,
        "draft": 10,
        "approving": 20,
        "effective": 60,
        "expired": 10,
        "rejected": 0
    }
}
```

### 15. 获取待审批合同

**接口地址**: /contract/pendingApproval
**请求方式**: GET
**请求参数**:
- page: 页码（默认1）
- size: 每页条数（默认10）

**响应示例**:
```json
{
    "code": 200,
    "message": "获取成功",
    "data": {
        "total": 5,
        "pages": 1,
        "list": [
            {
                "id": 1,
                "contractNo": "HT20240001",
                "contractName": "技术服务合同",
                "counterparty": "某科技公司",
                "amount": 50000.00,
                "creator": {
                    "id": 2,
                    "name": "张三",
                    "department": "技术部"
                },
                "submitTime": "2024-01-15 14:30:00"
            }
        ]
    }
}
```

## 数据字典

### 合同状态

| 状态值 | 描述 |
|--------|------|
| draft | 草稿 |
| approving | 审批中 |
| approved | 已通过 |
| rejected | 已拒绝 |
| effective | 已生效 |
| expired | 已过期 |
| terminated | 已终止 |

### 合同类型

| 类型值 | 描述 |
|--------|------|
| technical_service | 技术服务合同 |
| sales | 销售合同 |
| purchase | 采购合同 |
| employment | 劳动合同 |
| confidentiality | 保密协议 |
| other | 其他合同 |

### 用户角色

| 角色值 | 描述 |
|--------|------|
| admin | 系统管理员 |
| manager | 部门经理 |
| employee | 员工 |
| finance | 财务人员 |

## 权限说明

| 权限代码 | 描述 | 适用角色 |
|----------|------|----------|
| contract:list | 查看合同列表 | 所有角色 |
| contract:add | 添加合同 | employee, manager, admin |
| contract:edit | 编辑合同 | employee, manager, admin |
| contract:delete | 删除合同 | manager, admin |
| contract:approve | 审批合同 | manager, finance, admin |
| contract:view | 查看合同详情 | 所有角色 |
| contract:upload | 上传附件 | employee, manager, admin |
| contract:download | 下载附件 | 所有角色 |

## 开发说明

### 1. 接口调用顺序

1. 用户登录获取Session
2. 调用接口时自动携带Session Cookie
3. 接口返回JSON格式数据

### 2. 数据格式要求

- 日期格式: yyyy-MM-dd 或 yyyy-MM-dd HH:mm:ss
- 金额格式: 保留两位小数
- 字符串长度: 根据数据库字段限制

### 3. 错误处理

- 捕获所有异常并返回统一格式
- 记录详细错误日志
- 提供友好的错误提示

### 4. 性能优化

- 接口响应时间控制在1秒内
- 数据库查询添加索引
- 合理使用缓存
- 分页查询避免大量数据传输

## 版本历史

### v1.0.0 (2024-01-15)
- 初始版本
- 实现基本的合同管理功能
- 实现用户登录和权限控制
- 实现合同审批流程
- 实现附件管理功能