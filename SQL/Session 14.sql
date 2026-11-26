CREATE DATABASE IF NOT EXISTS food_orders_db;

USE food_orders_db;


-- TASK 1: CREATE ORDERS TABLE


CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);


-- INSERT 8 SAMPLE ORDERS

INSERT INTO Orders (order_id, user_id, order_date, total_amount)
VALUES
(1, 101, '2026-10-01', 250.00),
(2, 101, '2026-10-03', 400.00),
(3, 101, '2026-10-05', 300.00),
(4, 102, '2026-10-02', 150.00),
(5, 102, '2026-10-04', 350.00),
(6, 103, '2026-10-01', 500.00),
(7, 103, '2026-10-06', 200.00),
(8, 102, '2026-10-07', 450.00);


-- DISPLAY ALL ORDERS

SELECT *
FROM Orders;


-- TASK 2: LAG() - PREVIOUS ORDER AMOUNT


SELECT
    order_id,
    user_id,
    order_date,
    total_amount,
    LAG(total_amount) OVER (
        PARTITION BY user_id
        ORDER BY order_date, order_id
    ) AS previous_order_amount
FROM Orders
ORDER BY user_id, order_date, order_id;


-- TASK 3: LEAD() - NEXT ORDER AMOUNT


SELECT
    order_id,
    user_id,
    order_date,
    total_amount,
    LEAD(total_amount) OVER (
        PARTITION BY user_id
        ORDER BY order_date, order_id
    ) AS next_order_amount
FROM Orders
ORDER BY user_id, order_date, order_id;


-- TASK 4: RUNNING TOTAL FOR EACH USER


SELECT
    order_id,
    user_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER (
        PARTITION BY user_id
        ORDER BY order_date, order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM Orders
ORDER BY user_id, order_date, order_id;


-- TASK 5: THREE-ORDER MOVING AVERAGE


SELECT
    order_id,
    user_id,
    order_date,
    total_amount,
    ROUND(
        SUM(total_amount) OVER (
            PARTITION BY user_id
            ORDER BY order_date, order_id
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        )
        /
        COUNT(total_amount) OVER (
            PARTITION BY user_id
            ORDER BY order_date, order_id
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS moving_avg
FROM Orders
ORDER BY user_id, order_date, order_id;