CREATE DATABASE IF NOT EXISTS order_management;

USE order_management;

-- TASK 1: CREATE ORDERS TABLE

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    total_amount DECIMAL(10,2),
    order_date DATE
);


INSERT INTO Orders (order_id, user_name, total_amount, order_date)
VALUES
(1, 'Amit', 1500.00, '2026-10-01'),
(2, 'Priya', 2500.00, '2026-10-02'),
(3, 'Amit', 800.00, '2026-10-03'),
(4, 'Rahul', NULL, '2026-10-04'),
(5, 'Priya', 1200.00, '2026-10-05');


SELECT *
FROM Orders;


-- TASK 2: COUNT ORDERS PLACED BY EACH USER

SELECT
    user_name,
    COUNT(*) AS order_count
FROM Orders
GROUP BY user_name;


-- TASK 3: CALCULATE AVERAGE ORDER AMOUNT

SELECT
    AVG(total_amount) AS average_order_amount
FROM Orders;


-- TASK 4: FIND HIGHEST AND LOWEST ORDER AMOUNTS

SELECT
    MAX(total_amount) AS highest_order_amount,
    MIN(total_amount) AS lowest_order_amount
FROM Orders;


-- TASK 5: CALCULATE TOTAL SALES
-- EXCLUDE NULL VALUES

SELECT
    SUM(total_amount) AS total_sales
FROM Orders
WHERE total_amount IS NOT NULL;