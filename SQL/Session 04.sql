-- TASK 1: Create MusicPlaylist table
CREATE TABLE MusicPlaylist (
    id INT PRIMARY KEY,
    song_name VARCHAR(100),
    artist VARCHAR(100),
    genre VARCHAR(50),
    duration INT
);

-- Insert 5 songs
INSERT INTO MusicPlaylist (id, song_name, artist, genre, duration)
VALUES
(1, 'Perfect', 'Ed Sheeran', 'Pop', 263),
(2, 'Tum Hi Ho', 'Arijit Singh', 'Romantic', 262),
(3, 'With You', 'AP Dhillon', 'Punjabi', 202),
(4, 'Shape of You', 'Ed Sheeran', 'Pop', 234),
(5, 'Kesariya', 'Arijit Singh', 'Bollywood', 268);

-- Display all columns and rows
SELECT * FROM MusicPlaylist;


-- TASK 2: Display the first 3 songs
SELECT song_name, artist
FROM MusicPlaylist
ORDER BY id
LIMIT 3;


-- Create FoodOrders table for Tasks 3–5
CREATE TABLE FoodOrders (
    id INT PRIMARY KEY,
    restaurant VARCHAR(100),
    food_item VARCHAR(100),
    order_date DATE
);

-- Insert sample orders
INSERT INTO FoodOrders (id, restaurant, food_item, order_date)
VALUES
(1, 'Dominos', 'Pizza', '2026-10-10'),
(2, 'Zomato Kitchen', 'Burger', '2026-10-10'),
(3, 'Dominos', 'Garlic Bread', '2026-10-11'),
(4, 'McDonalds', 'Fries', '2026-10-11'),
(5, 'Zomato Kitchen', 'Sandwich', '2026-10-12');


-- TASK 3: Display unique restaurant names
SELECT DISTINCT restaurant
FROM FoodOrders;


-- TASK 4: Use column aliases
SELECT
    food_item AS Dish,
    order_date AS `Date Ordered`
FROM FoodOrders;


-- TASK 5: Display two distinct combinations
SELECT DISTINCT food_item, restaurant
FROM FoodOrders
ORDER BY food_item, restaurant
LIMIT 2;