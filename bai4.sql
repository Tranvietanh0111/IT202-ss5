CREATE DATABASE IF NOT EXISTS bai4;
USE bai4;

DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id     INT PRIMARY KEY AUTO_INCREMENT,
    product_name   VARCHAR(255) NOT NULL,
    price          DECIMAL(10,2) NOT NULL,
    stock          INT NOT NULL,
    sold_quantity  INT NOT NULL,
    status         ENUM('active', 'inactive') NOT NULL
);

INSERT INTO products (product_name, price, stock, sold_quantity, status) VALUES
('Laptop Dell', 15000000, 10, 120, 'active'),
('Chuột Logitech', 350000, 50, 300, 'active'),
('Bàn phím cơ', 1200000, 30, 220, 'active'),
('Tai nghe Bluetooth', 900000, 20, 180, 'active'),
('Màn hình Samsung', 4500000, 15, 90, 'active'),
('Ổ cứng SSD 1TB', 2500000, 25, 160, 'active'),
('USB 64GB', 250000, 100, 400, 'active'),
('Loa Bluetooth', 1800000, 40, 140, 'active'),
('Webcam Full HD', 1100000, 35, 130, 'active'),
('Balo Laptop', 700000, 60, 200, 'active'),
('Sạc dự phòng', 500000, 80, 170, 'active'),
('Chuột Gaming', 900000, 45, 210, 'active'),
('Bàn Laptop', 600000, 20, 95, 'inactive');

SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;

SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;

SELECT *
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;