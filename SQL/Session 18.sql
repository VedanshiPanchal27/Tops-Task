CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    artist_name VARCHAR(100),
    title VARCHAR(100)
);

INSERT INTO songs VALUES
(1, 'Arijit Singh', 'Song A'),
(2, 'Arijit Singh', 'Song B'),
(3, 'Arijit Singh', 'Song C'),
(4, 'Arijit Singh', 'Song D'),
(5, 'Shreya Ghoshal', 'Song E'),
(6, 'Shreya Ghoshal', 'Song F'),
(7, 'Shreya Ghoshal', 'Song G'),
(8, 'Atif Aslam', 'Song H'),
(9, 'Atif Aslam', 'Song I');

SELECT artist_name, COUNT(song_id) AS total_songs
FROM songs
GROUP BY artist_name
HAVING COUNT(song_id) > 3;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO users VALUES
(1, 'Rahul'),
(2, 'Priya'),
(3, 'Amit');

INSERT INTO orders VALUES
(101, 1, 500.00),
(102, 1, 300.00),
(103, 2, 700.00),
(104, 3, 200.00);

SELECT u.username, SUM(o.amount) AS total_order_amount
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.username;

CREATE TABLE restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    rating DECIMAL(2,1)
);

INSERT INTO restaurants VALUES
(1, 'Swagat Restaurant', 4.5),
(2, 'Pizza Palace', 4.0),
(3, 'Green Garden', 3.5),
(4, 'Dragon House', 4.8),
(5, 'South Spice', 3.2);

SELECT name, rating
FROM restaurants
WHERE rating > (
    SELECT AVG(rating)
    FROM restaurants
);

CREATE TABLE transactions (
    id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    transaction_date DATE
);

INSERT INTO transactions VALUES
(1, 101, 500.00, '2026-10-01'),
(2, 101, 200.00, '2026-10-03'),
(3, 101, 300.00, '2026-10-05'),
(4, 102, 400.00, '2026-10-02'),
(5, 102, 100.00, '2026-10-04');

SELECT
    id,
    user_id,
    amount,
    transaction_date,
    SUM(amount) OVER (
        PARTITION BY user_id
        ORDER BY transaction_date, id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM transactions
ORDER BY user_id, transaction_date, id;