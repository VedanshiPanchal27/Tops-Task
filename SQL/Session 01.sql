CREATE DATABASE music_streaming_app;
USE music_streaming_app;
CREATE TABLE playlists (
    playlist_id INT PRIMARY KEY,
    name VARCHAR(100),
    created_by VARCHAR(100)
);
INSERT INTO playlists (playlist_id, name, created_by)
VALUES
(1, 'Bollywood Hits', 'Amit'),
(2, 'Chill Vibes', 'Priya'),
(3, 'Workout Mix', 'Rahul');
SELECT * FROM playlists;
SELECT *
FROM playlists
WHERE created_by = 'Amit';

-- Explanation Using a Zomato Food Delivery App

-- In SQL, a table, a row, and a column are three important concepts used to organize and store data in a database.

-- Imagine that Zomato maintains a database table called orders to store customer order information.

-- Example:

-- order_id	customer_name	food_item	price
-- 101	Amit	Pizza	250
-- 102	Priya	Burger	150
-- 103	Rahul	Pasta	200
-- 1. Table

-- A table is a collection of related data organized into rows and columns.

-- For example, the orders table stores information about food orders placed by customers on Zomato.

-- 2. Row

-- A row is a single record in a table. It contains information about one particular entry.

-- For example:

-- order_id	customer_name	food_item	price
-- 101	Amit	Pizza	250

-- This row represents Amit's order for a pizza costing ₹250.

-- 3. Column

-- A column represents a particular type of information stored for every record in a table.

-- For example:

-- order_id stores the order ID.
-- customer_name stores the customer's name.
-- food_item stores the name of the food.
-- price stores the food order's price.