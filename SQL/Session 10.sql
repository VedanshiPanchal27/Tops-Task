CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;


-- TASK 1: FULL JOIN
-- INFLUENCERS AND COLLABORATIONS


CREATE TABLE Influencers (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Collaborations (
    id INT PRIMARY KEY,
    influencer1_id INT,
    influencer2_id INT,
    collab_date DATE
);


-- INSERT SAMPLE INFLUENCERS

INSERT INTO Influencers (id, name)
VALUES
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Neha'),
(5, 'Karan');


-- INSERT SAMPLE COLLABORATIONS

INSERT INTO Collaborations
(id, influencer1_id, influencer2_id, collab_date)
VALUES
(1, 1, 2, '2026-01-10'),
(2, 2, 3, '2026-02-15'),
(3, 6, 4, '2026-03-20');


-- FULL OUTER JOIN SIMULATION IN MYSQL

SELECT
    i1.name AS influencer1,
    i2.name AS influencer2,
    c.collab_date
FROM Influencers i1
LEFT JOIN Collaborations c
    ON i1.id = c.influencer1_id
LEFT JOIN Influencers i2
    ON c.influencer2_id = i2.id

UNION

SELECT
    i1.name AS influencer1,
    i2.name AS influencer2,
    c.collab_date
FROM Influencers i1
RIGHT JOIN Collaborations c
    ON i1.id = c.influencer1_id
LEFT JOIN Influencers i2
    ON c.influencer2_id = i2.id;


-- TASK 2: SELF JOIN
-- PLAYLISTS AND PARENT PLAYLISTS


CREATE TABLE Playlists (
    id INT PRIMARY KEY,
    user_id INT,
    playlist_name VARCHAR(100),
    parent_playlist_id INT
);


-- INSERT SAMPLE PLAYLISTS

INSERT INTO Playlists
(id, user_id, playlist_name, parent_playlist_id)
VALUES
(1, 101, 'My Music', NULL),
(2, 101, 'Bollywood Hits', 1),
(3, 101, 'Romantic Songs', 2),
(4, 102, 'Workout Mix', NULL),
(5, 102, 'Gym Songs', 4);


-- DISPLAY PLAYLISTS WITH THEIR PARENT PLAYLIST NAMES

SELECT
    child.playlist_name AS playlist_name,
    parent.playlist_name AS parent_playlist_name
FROM Playlists child
LEFT JOIN Playlists parent
    ON child.parent_playlist_id = parent.id;


-- TASK 3: MULTIPLE JOINS
-- USERS, ORDERS AND PAYMENTS


CREATE TABLE Users (
    id INT PRIMARY KEY,
    username VARCHAR(100)
);

CREATE TABLE Orders (
    id INT PRIMARY KEY,
    user_id INT,
    order_date DATE
);

CREATE TABLE Payments (
    id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2)
);


-- INSERT USERS

INSERT INTO Users (id, username)
VALUES
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Neha');


-- INSERT ORDERS

INSERT INTO Orders (id, user_id, order_date)
VALUES
(101, 1, '2026-10-01'),
(102, 2, '2026-10-02'),
(103, 1, '2026-10-03');


-- INSERT PAYMENTS

INSERT INTO Payments (id, order_id, amount)
VALUES
(1, 101, 500.00),
(2, 102, 750.00);


-- DISPLAY ALL USERS, INCLUDING USERS WITHOUT ORDERS OR PAYMENTS

SELECT
    u.username,
    o.order_date,
    p.amount AS payment_amount
FROM Users u
LEFT JOIN Orders o
    ON u.id = o.user_id
LEFT JOIN Payments p
    ON o.id = p.order_id;

-- TASK 4: REMOVE DUPLICATE RESTAURANT ROWS


CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Reviews (
    id INT PRIMARY KEY,
    restaurant_id INT,
    review_text VARCHAR(255)
);


-- INSERT RESTAURANTS

INSERT INTO Restaurants (id, name)
VALUES
(1, 'Swagat Restaurant'),
(2, 'Pizza Palace'),
(3, 'Dragon House');


-- INSERT REVIEWS

INSERT INTO Reviews (id, restaurant_id, review_text)
VALUES
(1, 1, 'Great food'),
(2, 1, 'Good service'),
(3, 2, 'Nice pizza');


-- JOIN WITHOUT DISTINCT

SELECT
    r.id,
    r.name
FROM Restaurants r
INNER JOIN Reviews rev
    ON r.id = rev.restaurant_id;


-- JOIN WITH DISTINCT TO REMOVE DUPLICATE RESTAURANTS

SELECT DISTINCT
    r.id,
    r.name
FROM Restaurants r
INNER JOIN Reviews rev
    ON r.id = rev.restaurant_id;


-- TASK 5: PRODUCTS AND CATEGORIES

CREATE TABLE Categories (
    id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE Products (
    id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT
);


-- INSERT CATEGORIES

INSERT INTO Categories (id, category_name)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home Appliances');


-- INSERT PRODUCTS

INSERT INTO Products (id, product_name, category_id)
VALUES
(101, 'Mobile Phone', 1),
(102, 'Laptop', 1),
(103, 'T-Shirt', 2),
(104, 'Washing Machine', 3);


-- QUERY 1: JOIN USING TABLE ALIASES

SELECT
    p.product_name,
    c.category_name
FROM Products p
INNER JOIN Categories c
    ON p.category_id = c.id;


-- QUERY 2: JOIN USING FULL TABLE NAMES

SELECT
    Products.product_name,
    Categories.category_name
FROM Products
INNER JOIN Categories
    ON Products.category_id = Categories.id;