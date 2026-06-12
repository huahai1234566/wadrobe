-- 创建数据库
CREATE DATABASE IF NOT EXISTS wardobe DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wardobe;

-- 按依赖顺序删除旧表
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS t_order_item;
DROP TABLE IF EXISTS t_order;
DROP TABLE IF EXISTS t_cart;
DROP TABLE IF EXISTS t_clothes;
DROP TABLE IF EXISTS t_clothing_type;
DROP TABLE IF EXISTS t_user;
SET FOREIGN_KEY_CHECKS = 1;

-- 用户表
CREATE TABLE IF NOT EXISTS t_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    student_id VARCHAR(30) UNIQUE,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    role INT DEFAULT 2 COMMENT '1-管理员 2-普通用户',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 服装分类表
CREATE TABLE IF NOT EXISTS t_clothing_type (
    id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 服装表
CREATE TABLE IF NOT EXISTS t_clothes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cloth_name VARCHAR(100) NOT NULL,
    image VARCHAR(255),
    type_id INT,
    style VARCHAR(50),
    size VARCHAR(20),
    price DOUBLE DEFAULT 0,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 购物车表
CREATE TABLE IF NOT EXISTS t_cart (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    clothes_id BIGINT NOT NULL,
    quantity INT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES t_user(id),
    FOREIGN KEY (clothes_id) REFERENCES t_clothes(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单表
CREATE TABLE IF NOT EXISTS t_order (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    order_no VARCHAR(50) NOT NULL UNIQUE,
    user_id BIGINT NOT NULL,
    total_price DOUBLE DEFAULT 0,
    status INT DEFAULT 0 COMMENT '0-待付款 1-已付款 2-已发货 3-已完成 4-已取消',
    address VARCHAR(255),
    phone VARCHAR(20),
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES t_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单明细表
CREATE TABLE IF NOT EXISTS t_order_item (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    order_id BIGINT NOT NULL,
    clothes_id BIGINT NOT NULL,
    cloth_name VARCHAR(100) NOT NULL,
    image VARCHAR(255),
    price DOUBLE DEFAULT 0,
    quantity INT DEFAULT 1,
    FOREIGN KEY (order_id) REFERENCES t_order(id),
    FOREIGN KEY (clothes_id) REFERENCES t_clothes(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 初始数据
INSERT INTO t_clothing_type (id, type_name) VALUES
(1, '衣服'), (2, '帽子'), (3, '鞋');

INSERT INTO t_user (username, student_id, password, phone, address, role) VALUES
('admin', NULL, '123456', '13800000000', '北京市朝阳区', 1),
('zhangsan', '2024001', '123456', '13900000000', '上海市浦东新区', 2);

INSERT INTO t_clothes (cloth_name, image, type_id, style, size, price) VALUES
('白色T恤', NULL, 1, '休闲', 'M', 99.00),
('黑色牛仔裤', NULL, 1, '休闲', 'L', 299.00),
('灰色卫衣', NULL, 1, '时尚', 'XL', 399.00),
('白色运动鞋', NULL, 3, '休闲', '42', 599.00),
('卡其色风衣', NULL, 1, '正式', 'L', 899.00),
('棒球帽', NULL, 2, '休闲', '均码', 129.00);
