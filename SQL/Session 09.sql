CREATE DATABASE IF NOT EXISTS zomato_app;

USE zomato_app;


-- TASK 1: CREATE RESTAURANTS TABLE


CREATE TABLE restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);


INSERT INTO restaurants (id, name, city)
VALUES
(1, 'Swagat Restaurant', 'Ahmedabad'),
(2, 'Pizza Palace', 'Surat'),
(3, 'Dragon House', 'Vadodara'),
(4, 'Green Garden', 'Ahmedabad');


CREATE TABLE dishes (
    id INT PRIMARY KEY,
    restaurant_id INT,
    dish_name VARCHAR(100),
    price DECIMAL(10,2)
);


-- INSERT DISHES
-- Restaurant 4 has no dishes.
-- Dish 8 has an invalid restaurant_id to simulate a data error.

INSERT INTO dishes (id, restaurant_id, dish_name, price)
VALUES
(1, 1, 'Paneer Tikka', 250.00),
(2, 1, 'Gujarati Thali', 300.00),
(3, 1, 'Dal Khichdi', 180.00),
(4, 2, 'Margherita Pizza', 220.00),
(5, 2, 'Farmhouse Pizza', 350.00),
(6, 3, 'Veg Manchurian', 200.00),
(7, 3, 'Hakka Noodles', 180.00),
(8, 99, 'Special Noodles', 150.00);


-- DISPLAY TABLES

SELECT * FROM restaurants;

SELECT * FROM dishes;


-- TASK 2: INNER JOIN
-- DISPLAY DISHES WITH RESTAURANT NAME AND CITY

SELECT
    dishes.dish_name,
    dishes.price,
    restaurants.name AS restaurant_name,
    restaurants.city
FROM restaurants
INNER JOIN dishes
    ON restaurants.id = dishes.restaurant_id;


-- TASK 3: LEFT JOIN
-- DISPLAY ALL RESTAURANTS AND THEIR DISHES


SELECT
    restaurants.name AS restaurant_name,
    restaurants.city,
    dishes.dish_name,
    dishes.price
FROM restaurants
LEFT JOIN dishes
    ON restaurants.id = dishes.restaurant_id;


-- TASK 4: RIGHT JOIN
-- DISPLAY ALL DISHES, INCLUDING UNLINKED DISHES


SELECT
    dishes.dish_name,
    dishes.price,
    restaurants.name AS restaurant_name,
    restaurants.city
FROM restaurants
RIGHT JOIN dishes
    ON restaurants.id = dishes.restaurant_id;


-- TASK 5: SPOTIFY PLAYLIST EXAMPLE


-- CREATE PLAYLISTS TABLE

CREATE TABLE playlists (
    playlist_id INT PRIMARY KEY,
    playlist_name VARCHAR(100)
);


-- CREATE SONGS TABLE

CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    playlist_id INT,
    song_name VARCHAR(100)
);


-- INSERT PLAYLISTS

INSERT INTO playlists (playlist_id, playlist_name)
VALUES
(1, 'Bollywood Hits'),
(2, 'Workout Mix'),
(3, 'Chill Vibes');


-- INSERT SONGS
-- Playlist 3 has no songs.

INSERT INTO songs (song_id, playlist_id, song_name)
VALUES
(1, 1, 'Tum Hi Ho'),
(2, 1, 'Kesariya'),
(3, 2, 'Believer'),
(4, 2, 'Stronger');


-- DISPLAY ALL PLAYLISTS AND THEIR SONGS

SELECT
    playlists.playlist_name,
    songs.song_name
FROM playlists
LEFT JOIN songs
    ON playlists.playlist_id = songs.playlist_id;