-- TASK 1: Create the Restaurants table
CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1),
    city VARCHAR(50)
);

-- Insert 5 sample records
INSERT INTO Restaurants (id, name, cuisine, rating, city)
VALUES
(1, 'Swagat Restaurant', 'North Indian', 4.5, 'Ahmedabad'),
(2, 'Swadisht Kitchen', 'Gujarati', 4.2, 'Surat'),
(3, 'Dragon House', 'Chinese', 4.3, 'Ahmedabad'),
(4, 'Pizza Palace', 'Italian', 3.8, 'Surat'),
(5, 'South Spice', 'South Indian', 4.6, 'Vadodara');

-- Display all restaurants
SELECT * FROM Restaurants;


-- TASK 2: Rating above 4.0 in Ahmedabad or Surat
SELECT *
FROM Restaurants
WHERE rating > 4.0
AND location IN ('Ahmedabad', 'Surat');

-- TASK 3: Names starting with 'Swa'
SELECT *
FROM Restaurants
WHERE name LIKE 'Swa%';


-- TASK 4: Ratings between 3.5 and 4.5
SELECT *
FROM Restaurants
WHERE rating BETWEEN 3.5 AND 4.5;


-- TASK 5: Selected cuisines
SELECT *
FROM Restaurants
WHERE cuisine IN ('Chinese', 'Italian', 'South Indian');