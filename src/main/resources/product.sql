CREATE DATABASE IF NOT EXISTS ssm_product_demo DEFAULT CHARACTER SET utf8mb4;
USE ssm_product_demo;

drop table if exists product;

CREATE TABLE product (
                         id INT PRIMARY KEY AUTO_INCREMENT COMMENT '商品主键ID',
                         goods_name VARCHAR(100) NOT NULL COMMENT '商品名称',
                         price DECIMAL(10,2) NOT NULL COMMENT '商品价格',
                         stock INT NOT NULL DEFAULT 0 COMMENT '库存数量',
                         category VARCHAR(50) COMMENT '商品分类',
                         create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '上架时间'
) COMMENT = '商品表';

INSERT INTO product(goods_name, price, stock, category, create_time)
VALUES
    ('无线蓝牙耳机', 129.90, 200, '数码配件', '2026-10-20 10:30:00'),
    ('机械键盘', 269.00, 85, '电脑外设', '2026-10-21 09:00:00'),
    ('纯棉短袖T恤', 59.90, 360, '服饰穿搭', '2026-10-22 14:20:00');
