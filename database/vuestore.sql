-- ============================================================
-- Vue3 大学生大作业 · 仿蘑菇街移动端商城 数据库脚本
-- 目标数据库：MySQL 5.7 / 8.0
-- 使用方法：mysql -u root -p < database/vuestore.sql
--           或在 Navicat / MySQL Workbench 中直接执行本文件
-- ============================================================

CREATE DATABASE IF NOT EXISTS `vuestore`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `vuestore`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `goods_cart`;
DROP TABLE IF EXISTS `store_order`;
DROP TABLE IF EXISTS `goods_list`;
DROP TABLE IF EXISTS `user`;

-- ------------------------------------------------------------
-- 1. 用户表
-- ------------------------------------------------------------
CREATE TABLE `user` (
  `id`       INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `tel`      VARCHAR(20)  NOT NULL                COMMENT '手机号（登录账号）',
  `pwd`      VARCHAR(64)  NOT NULL                COMMENT '密码（学习项目，明文存储）',
  `nickName` VARCHAR(50)  NOT NULL DEFAULT '默认'  COMMENT '昵称',
  `imgUrl`   VARCHAR(255) NOT NULL DEFAULT '1.png' COMMENT '头像',
  `token`    VARCHAR(512) DEFAULT NULL            COMMENT '注册时生成的 JWT',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tel` (`tel`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ------------------------------------------------------------
-- 2. 商品表（搜索 / 详情 / 加入购物车的数据来源）
-- ------------------------------------------------------------
CREATE TABLE `goods_list` (
  `id`     INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '商品ID',
  `name`   VARCHAR(200) NOT NULL                COMMENT '商品名称',
  `price`  DECIMAL(10,2) NOT NULL DEFAULT 0.00  COMMENT '商品价格',
  `num`    INT NOT NULL DEFAULT 0               COMMENT '销量',
  `imgUrl` VARCHAR(255) NOT NULL DEFAULT ''     COMMENT '商品主图（public 下的绝对路径）',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

INSERT INTO `goods_list` (`id`, `name`, `price`, `num`, `imgUrl`) VALUES
(1, '60两件春秋圆环拉链上衣高领显瘦修身长袖打底衫T恤女针织毛衣', 111.00, 500, '/images/list-1.webp'),
(2, '【送运费险】早秋黑色上衣女新款百搭纯色V领交叉长袖针织衫', 222.00, 222, '/images/list-2.webp'),
(3, '2件60露背t恤女短袖新款夏修身针织衫上衣冰丝体恤微透打底衫', 333.00, 333, '/images/list-3.webp'),
(4, '2件50元纯色百搭粉色体恤衫少女学生上衣服ins紧身短袖t恤', 444.00, 444, '/images/list-4.webp'),
(5, '大码女装短款法式不规则高级感上衣女胖mm显瘦遮肉内搭打底衫', 555.00, 555, '/images/list-5.jpg'),
(6, '60两件长袖t恤女春秋新款网红百搭露肩宽松设计感打底心机上衣', 666.00, 666, '/images/list-6.webp');

-- ------------------------------------------------------------
-- 3. 购物车表
-- ------------------------------------------------------------
CREATE TABLE `goods_cart` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '购物车条目ID',
  `uId`           INT UNSIGNED NOT NULL                COMMENT '用户ID',
  `goods_id`      INT UNSIGNED NOT NULL                COMMENT '商品ID',
  `goods_name`    VARCHAR(200) NOT NULL                COMMENT '商品名称快照',
  `goods_price`   DECIMAL(10,2) NOT NULL               COMMENT '商品单价快照',
  `goods_num`     INT NOT NULL DEFAULT 1               COMMENT '购买数量',
  `goods_imgUrl`  VARCHAR(255) NOT NULL DEFAULT ''     COMMENT '商品主图快照',
  PRIMARY KEY (`id`),
  KEY `idx_uid` (`uId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车表';

-- ------------------------------------------------------------
-- 4. 订单表
--    order_status：1 = 已下单（未支付） 2 = 已提交待支付
--                  3 = 支付成功        4 = 支付失败
-- ------------------------------------------------------------
CREATE TABLE `store_order` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '订单主键',
  `order_id`     VARCHAR(40)  NOT NULL                COMMENT '订单号（时间戳+随机数）',
  `goods_name`   VARCHAR(500) NOT NULL                COMMENT '商品名称（逗号拼接）',
  `goods_price`  DECIMAL(10,2) NOT NULL               COMMENT '订单总价',
  `goods_num`    INT NOT NULL                         COMMENT '商品总件数',
  `order_status` VARCHAR(4) NOT NULL DEFAULT '1'      COMMENT '订单状态',
  `uId`          INT UNSIGNED NOT NULL                COMMENT '下单用户ID',
  PRIMARY KEY (`id`),
  KEY `idx_order` (`order_id`),
  KEY `idx_uid` (`uId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

SET FOREIGN_KEY_CHECKS = 1;

-- 可选：插入一个测试账号（手机号 13800138000 / 密码 123456）
INSERT INTO `user` (`tel`, `pwd`, `nickName`, `imgUrl`, `token`) VALUES
('13800138000', '123456', '测试用户', '1.png', '');
