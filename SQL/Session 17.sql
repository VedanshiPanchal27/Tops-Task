-- TASK 1: CREATE RESTAURANT TABLE AND INSERT DATA

CREATE DATABASE IF NOT EXISTS zomato_db;

USE zomato_db;

CREATE TABLE IF NOT EXISTS Restaurant (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(100),
    location VARCHAR(100),
    average_rating DECIMAL(2,1)
);

-- Insert 5 sample restaurants
INSERT INTO Restaurant (id, name, cuisine, location, average_rating)
VALUES
(1, 'Swagat Restaurant', 'Gujarati', 'Ahmedabad', 4.5),
(2, 'Pizza Palace', 'Italian', 'Ahmedabad', 4.2),
(3, 'Green Garden', 'Gujarati', 'Surat', 4.0),
(4, 'Dragon House', 'Chinese', 'Ahmedabad', 4.3),
(5, 'South Spice', 'South Indian', 'Vadodara', 4.6);

-- Display all restaurants
SELECT *
FROM Restaurant;


-- TASK 2: COUNT RESTAURANTS BY CUISINE


SELECT
    cuisine,
    COUNT(*) AS restaurant_count
FROM Restaurant
GROUP BY cuisine
ORDER BY restaurant_count DESC;


-- TASK 3: CREATE REVIEW TABLE AND INSERT DATA


CREATE TABLE IF NOT EXISTS Review (
    id INT PRIMARY KEY,
    restaurant_id INT,
    user_name VARCHAR(100),
    rating DECIMAL(2,1),
    review_date DATE,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurant(id)
);

-- Insert 10 sample reviews
INSERT INTO Review (id, restaurant_id, user_name, rating, review_date)
VALUES
(1, 1, 'Amit', 5.0, '2026-09-01'),
(2, 1, 'Priya', 4.0, '2026-09-02'),
(3, 2, 'Rahul', 4.5, '2026-09-03'),
(4, 2, 'Neha', 4.0, '2026-09-04'),
(5, 3, 'Karan', 3.5, '2026-09-05'),
(6, 3, 'Amit', 4.0, '2026-09-06'),
(7, 4, 'Priya', 5.0, '2026-09-07'),
(8, 4, 'Rahul', 4.5, '2026-09-08'),
(9, 5, 'Neha', 5.0, '2026-09-09'),
(10, 5, 'Karan', 4.5, '2026-09-10');

-- Display all reviews
SELECT *
FROM Review;

-- TASK 4: RESTAURANT AVERAGE REVIEW RATINGS

SELECT
    r.name AS restaurant_name,
    r.cuisine,
    ROUND(AVG(rv.rating), 2) AS average_review_rating
FROM Restaurant r
INNER JOIN Review rv
    ON r.id = rv.restaurant_id
GROUP BY r.id, r.name, r.cuisine
ORDER BY average_review_rating DESC;


-- TASK 5: RANK RESTAURANTS WITHIN EACH CUISINE


WITH RestaurantRatings AS (
    SELECT
        r.id,
        r.name AS restaurant_name,
        r.cuisine,
        AVG(rv.rating) AS average_review_rating
    FROM Restaurant r
    INNER JOIN Review rv
        ON r.id = rv.restaurant_id
    GROUP BY r.id, r.name, r.cuisine
)
SELECT
    restaurant_name,
    cuisine,
    ROUND(average_review_rating, 2) AS average_review_rating,
    RANK() OVER (
        PARTITION BY cuisine
        ORDER BY average_review_rating DESC
    ) AS restaurant_rank
FROM RestaurantRatings
ORDER BY cuisine, restaurant_rank;