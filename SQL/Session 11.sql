-- Task 1: Find restaurants with an above-average rating in their city
-- Create Restaurants table
CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100),
    rating DECIMAL(2,1)
);

ALTER TABLE Restaurants
ADD COLUMN city VARCHAR(100);

ALTER TABLE Restaurants
ADD COLUMN rating DECIMAL(2,1);

UPDATE Restaurants
SET city = 'Ahmedabad', rating = 4.5
WHERE id = 1;

UPDATE Restaurants
SET city = 'Ahmedabad', rating = 3.8
WHERE id = 2;

UPDATE Restaurants
SET city = 'Ahmedabad', rating = 4.2
WHERE id = 3;

UPDATE Restaurants
SET city = 'Surat', rating = 4.6
WHERE id = 4;

UPDATE Restaurants
SET city = 'Surat', rating = 3.5
WHERE id = 5;

UPDATE Restaurants
SET city = 'Surat', rating = 4.0
WHERE id = 6;

-- Query: Find restaurants rated above their city's average
SELECT *
FROM Restaurants r
WHERE rating > (
    SELECT AVG(r2.rating)
    FROM Restaurants r2
    WHERE r2.city = r.city
);