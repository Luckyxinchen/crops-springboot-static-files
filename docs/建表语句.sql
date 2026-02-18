-- 农作物售卖与预定系统 数据库初始化脚本
-- 数据库类型: MySQL
create database crops;
use crops;
-- ----------------------------
-- Table structure for users
-- ----------------------------
CREATE TABLE IF NOT EXISTS `users` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `openid` VARCHAR(64) NOT NULL COMMENT '微信唯一标识',
  `nickname` VARCHAR(64) DEFAULT NULL COMMENT '用户昵称',
  `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像URL',
  `credit_score` INT DEFAULT 100 COMMENT '信用分',
  `role` TINYINT DEFAULT 1 COMMENT '角色 1:普通用户, 2:管理员',
  `last_profile_update` DATETIME DEFAULT NULL COMMENT '最后一次修改个人信息的时间',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_openid` (`openid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- Table structure for categories
-- ----------------------------
CREATE TABLE IF NOT EXISTS `categories` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(32) NOT NULL COMMENT '分类名称',
  `sort_order` INT DEFAULT 0 COMMENT '排序权重',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='分类表';

-- ----------------------------
-- Table structure for crops
-- ----------------------------
CREATE TABLE IF NOT EXISTS `crops` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `seller_id` BIGINT NOT NULL COMMENT '卖家ID (关联users.id)',
  `category_id` INT NOT NULL COMMENT '分类ID (关联categories.id)',
  `title` VARCHAR(128) NOT NULL COMMENT '标题',
  `description` TEXT COMMENT '详细描述',
  `price` DECIMAL(10,2) NOT NULL COMMENT '价格',
  `stock` INT NOT NULL DEFAULT 0 COMMENT '库存数量',
  `unit` VARCHAR(16) DEFAULT '斤' COMMENT '单位',
  `image_url` VARCHAR(255) DEFAULT NULL COMMENT '商品主图',
  `type` TINYINT DEFAULT 1 COMMENT '交易类型 1:现货售卖, 2:预定',
  `status` TINYINT DEFAULT 1 COMMENT '状态 1:上架中, 2:已售罄, 3:已下架, 4:已删除',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_seller_id` (`seller_id`),
  INDEX `idx_category_id` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='农作物商品表';

-- ----------------------------
-- Table structure for orders
-- ----------------------------
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_no` varchar(64) NOT NULL COMMENT '订单编号',
  `buyer_id` bigint NOT NULL COMMENT '买家ID (关联users.id)',
  `seller_id` bigint NOT NULL COMMENT '卖家ID (关联users.id)',
  `crop_id` bigint NOT NULL COMMENT '农作物ID (关联crops.id)',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '购买数量',
  `total_price` decimal(10,2) NOT NULL COMMENT '总金额',
  `type` tinyint DEFAULT '1' COMMENT '订单类型 1:售卖订单, 2:预定订单',
  `status` tinyint DEFAULT '1' COMMENT '订单状态 1:待支付, 2:已支付, 3:已发货, 4:已完成, 5:已取消',
  `remarks` text COMMENT '订单备注',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_buyer_id` (`buyer_id`),
  KEY `idx_seller_id` (`seller_id`),
  KEY `idx_crop_id` (`crop_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表'

-- ----------------------------
-- Table structure for messages
-- ----------------------------
CREATE TABLE IF NOT EXISTS `messages` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `sender_id` BIGINT DEFAULT 0 COMMENT '发送者ID (0表示系统通知)',
  `receiver_id` BIGINT NOT NULL COMMENT '接收者ID (关联users.id)',
  `content` TEXT NOT NULL COMMENT '消息内容',
  `type` TINYINT DEFAULT 1 COMMENT '消息类型 1:系统通知, 2:私信, 3:图片, 4:语音, 5:商品卡片',
  `is_read` TINYINT DEFAULT 0 COMMENT '是否已读 0:未读, 1:已读',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  INDEX `idx_receiver_id` (`receiver_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='消息表';

-- ----------------------------
-- 初始数据插入 (可选)
-- ----------------------------
INSERT INTO `categories` (`name`, `sort_order`) VALUES ('新鲜蔬菜', 10);
INSERT INTO `categories` (`name`, `sort_order`) VALUES ('时令水果', 9);
INSERT INTO `categories` (`name`, `sort_order`) VALUES ('五谷杂粮', 8);
INSERT INTO `categories` (`name`, `sort_order`) VALUES ('农副产品', 7);

SET FOREIGN_KEY_CHECKS = 1;