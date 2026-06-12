ALTER DATABASE wardobe CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wardobe;
ALTER TABLE t_user CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO t_user (username, password, nickname, email) VALUES
('admin', '123456', '管理员', 'admin@wardobe.com'),
('zhangsan', '123456', '张三', 'zhangsan@wardobe.com');
