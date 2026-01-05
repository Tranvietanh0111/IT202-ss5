CREATE DATABASE IF NOT EXISTS bai1;
USE bai1;

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id   INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price        DECIMAL(10,2) NOT NULL,
    stock        INT NOT NULL,
    status       ENUM('active', 'inactive') NOT NULL
);

INSERT INTO products (product_name, price, stock, status) VALUES
('Laptop Dell Inspiron', 15000000, 10, 'active'),
('Chuột Logitech', 350000, 50, 'active'),
('Bàn phím cơ', 1200000, 30, 'active'),
('Tai nghe Bluetooth', 900000, 20, 'inactive'),
('Màn hình Samsung', 4500000, 15, 'active'),
('Ổ cứng SSD 1TB', 2500000, 25, 'inactive');

SELECT * FROM products;

SELECT * FROM products
WHERE status = 'active';

SELECT * FROM products
WHERE price > 1000000;

SELECT * FROM products
WHERE status = 'active'
ORDER BY price ASC;
