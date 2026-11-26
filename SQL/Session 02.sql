CREATE DATABASE foodie_app;
USE foodie_app;
SHOW DATABASES;
CREATE TABLE restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1),
    location VARCHAR(100)
);
INSERT INTO restaurants (id, name, cuisine, rating, location)
VALUES
(1, 'Pizza Palace', 'Italian', 4.5, 'Ahmedabad'),
(2, 'Punjabi Tadka', 'North Indian', 4.2, 'Ahmedabad'),
(3, 'South Spice', 'South Indian', 4.7, 'Gandhinagar');
SELECT * FROM restaurants;
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20) UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE test_restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50)
);