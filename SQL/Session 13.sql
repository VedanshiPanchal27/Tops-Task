CREATE DATABASE IF NOT EXISTS spotify_app;

USE spotify_app;


-- TASK 1: CREATE PLAYLISTS TABLE


CREATE TABLE Playlists (
    id INT PRIMARY KEY,
    user_id INT,
    playlist_name VARCHAR(100),
    total_likes INT
);


-- INSERT 8 SAMPLE RECORDS

INSERT INTO Playlists (id, user_id, playlist_name, total_likes)
VALUES
(1, 101, 'Bollywood Hits', 500),
(2, 101, 'Romantic Songs', 800),
(3, 101, 'Workout Mix', 300),
(4, 102, 'Chill Vibes', 900),
(5, 102, 'Party Songs', 600),
(6, 103, 'Sad Songs', 400),
(7, 103, 'Trending Music', 800),
(8, 104, 'Daily Favorites', 200);


-- DISPLAY ALL PLAYLISTS

SELECT *
FROM Playlists;


-- TASK 2: ROW_NUMBER()
-- ASSIGN A UNIQUE ROW NUMBER TO EACH PLAYLIST


SELECT
    playlist_name,
    user_id,
    total_likes,
    ROW_NUMBER() OVER (
        ORDER BY total_likes DESC, id ASC
    ) AS row_num
FROM Playlists;


-- TASK 3: RANK()
-- RANK ALL PLAYLISTS BY TOTAL LIKES


SELECT
    playlist_name,
    user_id,
    total_likes,
    RANK() OVER (
        ORDER BY total_likes DESC
    ) AS playlist_rank
FROM Playlists;


-- TASK 4: DENSE_RANK()
-- RANK PLAYLISTS SEPARATELY FOR EACH USER


SELECT
playlist_name,user_id,total_likes,
    DENSE_RANK() OVER (
        PARTITION BY user_id
        ORDER BY total_likes DESC
        ) AS `dense_rank`
FROM Playlists;


-- TASK 5: TOP 2 PLAYLISTS PER USER


WITH RankedPlaylists AS (
    SELECT
        playlist_name,
        user_id,
        total_likes,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY total_likes DESC, id ASC
        ) AS row_num
    FROM Playlists
)
SELECT
    playlist_name,
    user_id,
    total_likes,
    row_num
FROM RankedPlaylists
WHERE row_num <= 2
ORDER BY user_id, row_num;