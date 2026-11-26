-- ==========================================
-- STEP 1: CREATE DATABASE
-- ==========================================

CREATE DATABASE IF NOT EXISTS shopping_app;

USE shopping_app;


-- ==========================================
-- TASK 1: CREATE PRODUCTS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);


-- INSERT SAMPLE PRODUCTS

INSERT INTO products (product_name, price)
VALUES
('Mobile Phone', 15000),
('Laptop', 55000),
('Headphones', 2000),
('Keyboard', 1500),
('Smart Watch', 5000),
('Mouse', 800),
('Tablet', 22000),
('Monitor', 12000);


-- TASK 1: DISPLAY ALL PRODUCTS FROM LOWEST TO HIGHEST PRICE

SELECT *
FROM products
ORDER BY price ASC;


-- ==========================================
-- TASK 2: TOP 5 MOST EXPENSIVE PRODUCTS
-- ==========================================

SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;


-- ==========================================
-- TASK 3: CREATE MOVIES TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    release_year INT,
    rating DECIMAL(3,1)
);


-- INSERT SAMPLE MOVIES

INSERT INTO movies (title, release_year, rating)
VALUES
('3 Idiots', 2009, 8.4),
('Dangal', 2016, 8.3),
('Jawan', 2023, 7.0),
('Pathaan', 2023, 5.8),
('12th Fail', 2023, 8.9),
('Animal', 2023, 6.1),
('Drishyam 2', 2022, 8.2);


-- TASK 3: SORT BY RELEASE YEAR AND RATING

SELECT *
FROM movies
ORDER BY release_year DESC, rating DESC;


-- ==========================================
-- TASK 4: CREATE RESTAURANTS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    cuisine VARCHAR(100),
    rating DECIMAL(2,1),
    city VARCHAR(100)
);


-- INSERT SAMPLE RESTAURANTS

INSERT INTO restaurants (name, cuisine, rating, city)
VALUES
('Swagat Restaurant', 'North Indian', 4.5, 'Ahmedabad'),
('Pizza Palace', 'Italian', 3.8, 'Surat'),
('Dragon House', 'Chinese', 4.3, 'Ahmedabad'),
('South Spice', 'South Indian', 4.6, 'Vadodara'),
('Swadisht Kitchen', 'Gujarati', 4.2, 'Surat'),
('Food Corner', 'Fast Food', 4.0, 'Ahmedabad'),
('Royal Dine', 'Multi-Cuisine', 4.4, 'Surat'),
('Green Garden', 'Vegetarian', 4.1, 'Vadodara'),
('Urban Cafe', 'Cafe', 4.2, 'Ahmedabad'),
('Tasty Treat', 'Fast Food', 3.9, 'Surat'),
('Spice Villa', 'North Indian', 4.3, 'Ahmedabad');


-- TASK 4: DISPLAY FIRST 10 RESTAURANTS ALPHABETICALLY

SELECT *
FROM restaurants
ORDER BY name ASC
LIMIT 10;


-- ==========================================
-- TASK 5: CREATE SONGS TABLE
-- ==========================================

CREATE TABLE IF NOT EXISTS songs (
    song_id INT PRIMARY KEY AUTO_INCREMENT,
    song_name VARCHAR(100),
    artist VARCHAR(100),
    play_count INT,
    added_at DATE
);


-- INSERT SAMPLE SONGS

INSERT INTO songs (song_name, artist, play_count, added_at)
VALUES
('With You', 'AP Dhillon', 50000, '2026-10-10'),
('Excuses', 'AP Dhillon', 50000, '2026-10-11'),
('Brown Munde', 'AP Dhillon', 45000, '2026-10-09'),
('Perfect', 'Ed Sheeran', 60000, '2026-10-08'),
('Tum Hi Ho', 'Arijit Singh', 45000, '2026-10-12'),
('Kesariya', 'Arijit Singh', 40000, '2026-10-07');


-- TASK 5: DISPLAY TOP 3 TRENDING SONGS

SELECT *
FROM songs
ORDER BY play_count DESC, added_at DESC
LIMIT 3;