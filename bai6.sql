CREATE DATABASE IF NOT EXISTS bai6;
USE bai6;

DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id    INT PRIMARY KEY AUTO_INCREMENT,
    product_name  VARCHAR(255) NOT NULL,
    price         DECIMAL(10,2) NOT NULL,
    stock         INT NOT NULL,
    status        ENUM('active', 'inactive') NOT NULL
);

INSERT INTO products (product_name, price, stock, status) VALUES
('Bàn phím cơ', 1200000, 30, 'active'),
('Chuột Gaming', 1500000, 40, 'active'),
('Tai nghe Bluetooth', 1800000, 25, 'active'),
('Ổ cứng SSD 512GB', 2300000, 20, 'active'),
('USB 128GB', 1100000, 60, 'active'),
('Webcam Full HD', 2500000, 15, 'active'),
('Loa Bluetooth', 2700000, 18, 'active'),
('Balo Laptop', 1300000, 35, 'active'),
('Chuột không dây', 1400000, 45, 'active'),
('Giá đỡ Laptop', 1000000, 50, 'active'),
('Tai nghe Gaming', 2900000, 12, 'active'),
('Ổ cứng SSD 1TB', 3200000, 10, 'active'),  
('Chuột thường', 500000, 70, 'active'),     
('Bàn phím thường', 800000, 55, 'inactive');

SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;

SELECT *
FROM products
WHERE status = 'active'
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 10;