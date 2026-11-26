CREATE DATABASE IF NOT EXISTS payment_app;

USE payment_app;


-- TASK 1: CREATE ORDERS TABLE

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2)
);


-- INSERT 8 SAMPLE RECORDS

INSERT INTO Orders (order_id, user_id, payment_method, amount)
VALUES
(1, 101, 'UPI', 250.00),
(2, 102, 'Card', 500.00),
(3, 101, 'Wallet', 350.00),
(4, 103, 'COD', 200.00),
(5, 102, 'UPI', 450.00),
(6, 104, 'Card', 800.00),
(7, 103, 'Wallet', 400.00),
(8, 101, 'UPI', 600.00);


-- DISPLAY ALL ORDERS

SELECT *
FROM Orders;


-- TASK 2: COUNT ORDERS BY PAYMENT METHOD


SELECT
    payment_method,
    COUNT(*) AS order_count
FROM Orders
GROUP BY payment_method;


-- TASK 3: TOTAL SPENDING BY EACH USER


SELECT
    user_id,
    SUM(amount) AS total_spend
FROM Orders
GROUP BY user_id;


-- TASK 4: PAYMENT METHODS WITH
-- AVERAGE ORDER AMOUNT GREATER THAN 300

SELECT
    payment_method,
    AVG(amount) AS average_amount
FROM Orders
GROUP BY payment_method
HAVING AVG(amount) > 300;


-- TASK 5: DIFFERENCE BETWEEN WHERE AND HAVING

-- EXAMPLE 1: WHERE
-- Show orders where the amount is greater than 300

SELECT *
FROM Orders
WHERE amount > 300;


-- EXAMPLE 2: HAVING
-- Show users whose total spending is greater than 700

SELECT
user_id,
SUM(amount) AS total_spend
FROM Orders
GROUP BY user_id
HAVING SUM(amount) > 700;