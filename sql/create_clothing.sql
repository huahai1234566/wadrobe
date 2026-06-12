USE wardobe;

CREATE TABLE IF NOT EXISTS t_clothing (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    color VARCHAR(30),
    season VARCHAR(30),
    brand VARCHAR(50),
    image_url VARCHAR(255),
    description VARCHAR(500),
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES t_user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 测试数据（admin 用户 id=1）
INSERT INTO t_clothing (user_id, name, category, color, season, brand, description) VALUES
(1, '白色T恤', '上衣', '白色', '夏', '优衣库', '纯棉基础款白色T恤'),
(1, '黑色牛仔裤', '裤子', '黑色', '四季', 'Levi''s', '经典直筒黑色牛仔裤'),
(1, '灰色卫衣', '上衣', '灰色', '春', 'Nike', '连帽灰色卫衣'),
(1, '白色运动鞋', '鞋子', '白色', '四季', 'Adidas', '小白鞋百搭款'),
(1, '卡其色风衣', '外套', '卡其色', '秋', 'Burberry', '经典款风衣'),
(1, '红色围巾', '配饰', '红色', '冬', '无品牌', '羊毛保暖围巾');
