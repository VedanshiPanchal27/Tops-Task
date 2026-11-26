-- TASK 1: CREATE FOODORDERS TABLE

CREATE DATABASE IF NOT EXISTS food_delivery_db;

USE food_delivery_db;

CREATE TABLE IF NOT EXISTS FoodOrders (
    order_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    customer_name VARCHAR(100),
    order_amount DECIMAL(10,2),
    order_date DATE
);

-- Insert sample food delivery orders
INSERT INTO FoodOrders
    (order_id, restaurant_name, customer_name, order_amount, order_date)
VALUES
    (1, 'Swagat Restaurant', 'Amit', 450.00, '2026-10-01'),
    (2, 'Pizza Palace', 'Priya', 650.00, '2026-10-02'),
    (3, 'Green Garden', 'Amit', 300.00, '2026-10-03'),
    (4, 'Pizza Palace', 'Rahul', 550.00, '2026-10-04'),
    (5, 'Swagat Restaurant', 'Priya', 400.00, '2026-10-05'),
    (6, 'Food Corner', 'Amit', 700.00, '2026-10-06'),
    (7, 'Green Garden', 'Rahul', 250.00, '2026-10-07'),
    (8, 'Pizza Palace', 'Priya', 800.00, '2026-10-08'),
    (9, 'Food Corner', 'Neha', 350.00, '2026-10-09'),
    (10, 'Swagat Restaurant', 'Amit', 500.00, '2026-10-10');

-- Display all food orders
SELECT *
FROM FoodOrders;


-- TASK 2: CREATE TOPSONGS TABLE

CREATE TABLE IF NOT EXISTS TopSongs (
    song_id INT PRIMARY KEY,
    song_title VARCHAR(150),
    artist VARCHAR(100),
    streams BIGINT,
    release_date DATE
);

-- Insert 5 sample songs
INSERT INTO TopSongs
    (song_id, song_title, artist, streams, release_date)
VALUES
    (1, 'Blinding Lights', 'The Weeknd', 4000000000, '2019-11-29'),
    (2, 'Shape of You', 'Ed Sheeran', 3800000000, '2017-01-06'),
    (3, 'Starboy', 'The Weeknd', 3200000000, '2016-09-22'),
    (4, 'Perfect', 'Ed Sheeran', 2500000000, '2017-03-03'),
    (5, 'As It Was', 'Harry Styles', 2000000000, '2022-03-31');

-- Display all songs
SELECT *
FROM TopSongs;


-- TASK 3: TOP 3 CUSTOMERS BY TOTAL SPENDING


SELECT
    customer_name,
    SUM(order_amount) AS total_spent
FROM FoodOrders
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 3;


-- TASK 4: RESTAURANT PERFORMANCE REPORT


SELECT
    restaurant_name,
    COUNT(order_id) AS number_of_orders,
    SUM(order_amount) AS total_order_amount
FROM FoodOrders
GROUP BY restaurant_name
ORDER BY total_order_amount DESC;


-- TASK 5: DASHBOARD KPIs

SELECT
    'Average Order Amount' AS kpi_name,
    ROUND(AVG(order_amount), 2) AS kpi_value
FROM FoodOrders

UNION ALL

SELECT
    'Unique Customers' AS kpi_name,
    COUNT(DISTINCT customer_name) AS kpi_value
FROM FoodOrders;