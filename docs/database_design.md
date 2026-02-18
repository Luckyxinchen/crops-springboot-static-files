# 农作物售卖与预定系统 - 数据库设计文档

## 1. 设计原则
- **逻辑关联**：不使用物理外键约束（除主键和唯一键外），所有业务逻辑关联由代码层（Spring Boot）维护，以提高系统灵活性和分布式扩展性。
- **命名规范**：采用下划线命名法，表名使用复数或模块名。
- **通用字段**：核心表均包含 `created_at` 和 `updated_at` 字段。

## 2. 数据库表结构

### 2.1 用户表 (users)
用于存储微信用户信息及系统角色。

| 字段名 | 类型 | 描述 | 备注 |
| :--- | :--- | :--- | :--- |
| id | BIGINT | 主键ID | 自增 |
| openid | VARCHAR(64) | 微信唯一标识 | 唯一键 |
| nickname | VARCHAR(64) | 用户昵称 | |
| avatar | VARCHAR(255) | 头像URL | |
| credit_score | INT | 信用分 | 默认100 |
| role | TINYINT | 角色 | 1:普通用户, 2:管理员 |
| created_at | DATETIME | 创建时间 | |
| updated_at | DATETIME | 更新时间 | |

### 2.2 分类表 (categories)
农作物分类信息。

| 字段名 | 类型 | 描述 | 备注 |
| :--- | :--- | :--- | :--- |
| id | INT | 主键ID | 自增 |
| name | VARCHAR(32) | 分类名称 | 如：新鲜蔬菜 |
| sort_order | INT | 排序权重 | 数值越大越靠前 |
| created_at | DATETIME | 创建时间 | |

### 2.3 农作物商品表 (crops)
存储发布的农作物信息。

| 字段名 | 类型 | 描述 | 备注 |
| :--- | :--- | :--- | :--- |
| id | BIGINT | 主键ID | 自增 |
| seller_id | BIGINT | 卖家ID | 逻辑关联 users.id |
| category_id | INT | 分类ID | 逻辑关联 categories.id |
| title | VARCHAR(128) | 标题 | |
| description | TEXT | 详细描述 | |
| price | DECIMAL(10,2) | 价格 | |
| stock | INT | 库存数量 | |
| unit | VARCHAR(16) | 单位 | 如：斤、箱、个 |
| image_url | VARCHAR(255) | 商品主图 | |
| type | TINYINT | 交易类型 | 1:现货售卖, 2:预定 |
| status | TINYINT | 状态 | 1:上架中, 2:已售罄, 3:已下架 |
| created_at | DATETIME | 创建时间 | |
| updated_at | DATETIME | 更新时间 | |

### 2.4 订单表 (orders)
记录购买和预定交易。

| 字段名 | 类型 | 描述 | 备注 |
| :--- | :--- | :--- | :--- |
| id | BIGINT | 主键ID | 自增 |
| order_no | VARCHAR(64) | 订单编号 | 唯一键 |
| buyer_id | BIGINT | 买家ID | 逻辑关联 users.id |
| seller_id | BIGINT | 卖家ID | 逻辑关联 users.id |
| crop_id | BIGINT | 农作物ID | 逻辑关联 crops.id |
| quantity | INT | 购买数量 | |
| total_price | DECIMAL(10,2) | 总金额 | |
| type | TINYINT | 订单类型 | 1:售卖订单, 2:预定订单 |
| status | TINYINT | 订单状态 | 1:待支付, 2:已支付, 3:已发货, 4:已完成, 5:已取消 |
| created_at | DATETIME | 创建时间 | |
| updated_at | DATETIME | 更新时间 | |

### 2.5 消息表 (messages)
系统通知与用户私信。

| 字段名 | 类型 | 描述 | 备注 |
| :--- | :--- | :--- | :--- |
| id | BIGINT | 主键ID | 自增 |
| sender_id | BIGINT | 发送者ID | 0表示系统通知 |
| receiver_id | BIGINT | 接收者ID | 逻辑关联 users.id |
| content | TEXT | 消息内容 | |
| type | TINYINT | 消息类型 | 1:系统通知, 2:私信 |
| is_read | TINYINT | 是否已读 | 0:未读, 1:已读 |
| created_at | DATETIME | 创建时间 | |