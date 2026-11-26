-- Task 1: Find products with a rating above 4.5 using a CTE
-- Create Products table
CREATE TABLE Products (
    id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    rating DECIMAL(2,1)
);

-- Insert sample data
INSERT INTO Products (id, product_name, price, rating)
VALUES
(1, 'Smartphone', 15000, 4.8),
(2, 'Laptop', 55000, 4.6),
(3, 'Headphones', 2000, 4.2),
(4, 'Smart Watch', 5000, 4.9),
(5, 'Keyboard', 1500, 4.3);

-- Task 1: Use a CTE to find products rated above 4.5
WITH TopRatedProducts AS (
    SELECT *
    FROM Products
    WHERE rating > 4.5
)
SELECT *
FROM TopRatedProducts;


-- Task 2: Find restaurants in Ahmedabad with delivery charges under ₹50


CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    delivery_charge DECIMAL(10,2)
);

INSERT INTO Restaurants (id, name, city, delivery_charge)
VALUES
(1, 'Swagat Restaurant', 'Ahmedabad', 30),
(2, 'Food Corner', 'Ahmedabad', 40),
(3, 'Pizza Palace', 'Surat', 25),
(4, 'Green Garden', 'Ahmedabad', 60),
(5, 'Royal Dine', 'Ahmedabad', 45);

SELECT *
FROM (
    SELECT *
    FROM Restaurants
    WHERE city = 'Ahmedabad'
) AS AhmedabadRestaurants
WHERE delivery_charge < 50;

WITH AhmedabadRestaurants AS (
    SELECT *
    FROM Restaurants
    WHERE city = 'Ahmedabad'
)
SELECT *
FROM AhmedabadRestaurants
WHERE delivery_charge < 50;

-- Task 3: Find the top 3 most-followed users and top 3 most-liked posts

CREATE TABLE Users (
    id INT PRIMARY KEY,
    username VARCHAR(100),
    followers INT
);

CREATE TABLE Posts (
    id INT PRIMARY KEY,
    post_title VARCHAR(100),
    likes INT
);

INSERT INTO Users (id, username, followers)
VALUES
(1, 'Amit', 5000),
(2, 'Priya', 12000),
(3, 'Rahul', 8000),
(4, 'Neha', 20000),
(5, 'Karan', 15000);

INSERT INTO Posts (id, post_title, likes)
VALUES
(1, 'Travel Memories', 1200),
(2, 'Food Photography', 3500),
(3, 'Fitness Journey', 2800),
(4, 'Nature Views', 5000),
(5, 'Fashion Trends', 4200);

WITH TopUsers AS (
    SELECT username AS item_name,
           followers AS popularity,
           'User' AS item_type
    FROM Users
    ORDER BY followers DESC, id ASC
    LIMIT 3
),
TopPosts AS (
    SELECT post_title AS item_name,
           likes AS popularity,
           'Post' AS item_type
    FROM Posts
    ORDER BY likes DESC, id ASC
    LIMIT 3
)
SELECT item_type, item_name, popularity
FROM TopUsers

UNION ALL

SELECT item_type, item_name, popularity
FROM TopPosts;

-- Task 4: Generate dates for the next 7 days using a recursive CTE

WITH RECURSIVE DateList AS (
    -- Base case: today's date
    SELECT CURDATE() AS booking_date

    UNION ALL

    -- Recursive case: add one day
    SELECT DATE_ADD(booking_date, INTERVAL 1 DAY)
    FROM DateList
    WHERE booking_date < DATE_ADD(CURDATE(), INTERVAL 6 DAY)
)
SELECT booking_date
FROM DateList
ORDER BY booking_date;