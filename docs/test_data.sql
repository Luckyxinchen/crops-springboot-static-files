-- 农作物售卖与预定系统 测试数据插入脚本
USE crops;

-- 1. 插入用户数据
-- 管理员
INSERT INTO `users` (`openid`, `nickname`, `avatar`, `credit_score`, `role`) 
VALUES ('admin_openid_001', '系统管理员', 'https://img.yzcdn.cn/vant/cat.jpeg', 100, 2);

-- 农户 (卖家)
INSERT INTO `users` (`openid`, `nickname`, `avatar`, `credit_score`, `role`) 
VALUES ('seller_openid_001', '老王农场', 'https://img.yzcdn.cn/vant/apple-1.jpg', 98, 1);
INSERT INTO `users` (`openid`, `nickname`, `avatar`, `credit_score`, `role`) 
VALUES ('seller_openid_002', '翠花家的小菜园', 'https://img.yzcdn.cn/vant/apple-2.jpg', 100, 1);

-- 消费者 (买家)
INSERT INTO `users` (`openid`, `nickname`, `avatar`, `credit_score`, `role`) 
VALUES ('buyer_openid_001', '爱吃青菜的小明', 'https://img.yzcdn.cn/vant/apple-3.jpg', 95, 1);

-- 2. 插入分类数据 (如果之前没插入)
-- 注意：如果建表语句里已经有了，这里会因为ID冲突报错，所以使用 INSERT IGNORE 或先清空
TRUNCATE TABLE `categories`;
INSERT INTO `categories` (`id`, `name`, `sort_order`) VALUES (1, '新鲜蔬菜', 10);
INSERT INTO `categories` (`id`, `name`, `sort_order`) VALUES (2, '时令水果', 9);
INSERT INTO `categories` (`id`, `name`, `sort_order`) VALUES (3, '五谷杂粮', 8);
INSERT INTO `categories` (`id`, `name`, `sort_order`) VALUES (4, '农副产品', 7);

-- 3. 插入农作物商品数据
-- 卖家1 (老王) 的商品
INSERT INTO `crops` (`seller_id`, `category_id`, `title`, `description`, `price`, `stock`, `unit`, `image_url`, `type`, `status`) 
VALUES (2, 1, '高山大白菜', '自家高山种植，无农药，清甜可口。', 2.50, 500, '斤', 'https://img.yzcdn.cn/vant/apple-1.jpg', 1, 1);

INSERT INTO `crops` (`seller_id`, `category_id`, `title`, `description`, `price`, `stock`, `unit`, `image_url`, `type`, `status`) 
VALUES (2, 2, '红富士苹果', '产地直发，脆甜多汁，现摘现发。', 5.80, 200, '斤', 'https://img.yzcdn.cn/vant/apple-2.jpg', 1, 1);

-- 卖家2 (翠花) 的商品
INSERT INTO `crops` (`seller_id`, `category_id`, `title`, `description`, `price`, `stock`, `unit`, `image_url`, `type`, `status`) 
VALUES (3, 3, '五常大米', '2023新米，香糯可口，营养丰富。', 8.50, 1000, '斤', 'https://img.yzcdn.cn/vant/apple-3.jpg', 1, 1);

-- 预定商品
INSERT INTO `crops` (`seller_id`, `category_id`, `title`, `description`, `price`, `stock`, `unit`, `image_url`, `type`, `status`) 
VALUES (3, 2, '预定：汶川大樱桃', '预计5月中旬上市，现在预定享8折优惠。', 35.00, 100, '斤', 'https://img.yzcdn.cn/vant/apple-4.jpg', 2, 1);

-- 4. 插入订单数据
-- 小明买了大白菜
INSERT INTO `orders` (`order_no`, `buyer_id`, `seller_id`, `crop_id`, `quantity`, `total_price`, `type`, `status`) 
VALUES ('ORD202402180001', 4, 2, 1, 10, 25.00, 1, 2);

-- 小明预定了樱桃
INSERT INTO `orders` (`order_no`, `buyer_id`, `seller_id`, `crop_id`, `quantity`, `total_price`, `type`, `status`) 
VALUES ('ORD202402180002', 4, 3, 4, 2, 70.00, 2, 1);

-- 5. 插入消息数据
-- 系统通知
INSERT INTO `messages` (`sender_id`, `receiver_id`, `content`, `type`, `is_read`) 
VALUES (0, 4, '欢迎来到农作物售卖系统！您的账号已激活。', 1, 1);

-- 交易通知
INSERT INTO `messages` (`sender_id`, `receiver_id`, `content`, `type`, `is_read`) 
VALUES (0, 2, '您有一笔新的订单：ORD202402180001，请及时处理。', 1, 0);