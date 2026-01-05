CREATE DATABASE IF NOT EXISTS bai3;
USE bai3;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id      INT PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT NOT NULL,
    total_amount  DECIMAL(10,2) NOT NULL,
    order_date    DATE NOT NULL,
    status        ENUM('pending', 'completed', 'cancelled') NOT NULL
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 3200000, '2024-11-01', 'completed'),
(2, 8500000, '2024-11-05', 'completed'),
(3, 1200000, '2024-11-10', 'pending'),
(4, 6400000, '2024-11-15', 'completed'),
(5, 2100000, '2024-11-18', 'cancelled'),
(2, 9900000, '2024-11-20', 'completed'),
(1, 4500000, '2024-11-22', 'pending');

SELECT *
FROM orders
WHERE status = 'completed';

SELECT *
FROM orders
WHERE total_amount > 5000000;

SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;

SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;