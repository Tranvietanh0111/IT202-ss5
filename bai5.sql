CREATE DATABASE IF NOT EXISTS bai5;
USE bai5;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id     INT PRIMARY KEY AUTO_INCREMENT,
    customer_id  INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date   DATE NOT NULL,
    status       ENUM('pending', 'completed', 'cancelled') NOT NULL
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 1200000, '2024-11-01', 'completed'),
(2, 3500000, '2024-11-02', 'pending'),
(3, 8900000, '2024-11-03', 'completed'),
(4, 2200000, '2024-11-04', 'completed'),
(5, 5100000, '2024-11-05', 'pending'),
(6, 4300000, '2024-11-06', 'completed'),
(7, 9900000, '2024-11-07', 'completed'),
(8, 1500000, '2024-11-08', 'pending'),
(9, 2700000, '2024-11-09', 'completed'),
(10, 7800000, '2024-11-10', 'completed'),
(11, 6400000, '2024-11-11', 'pending'),
(12, 2100000, '2024-11-12', 'completed'),
(13, 3300000, '2024-11-13', 'cancelled'),
(14, 4700000, '2024-11-14', 'completed'),
(15, 5600000, '2024-11-15', 'pending'),
(16, 2900000, '2024-11-16', 'completed');

SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 0;

SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 5;

SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 10;