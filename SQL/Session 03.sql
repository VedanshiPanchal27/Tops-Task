-- Task 1: Create the Playlist table
CREATE TABLE Playlist (
    id INT PRIMARY KEY,
    song_name VARCHAR(100),
    artist VARCHAR(100),
    duration INT
);

-- Insert one song
INSERT INTO Playlist (id, song_name, artist, duration)
VALUES (1, 'Perfect', 'Ed Sheeran', 263);


-- Task 2: Insert three more songs
INSERT INTO Playlist (id, song_name, artist, duration)
VALUES
(2, 'Tum Hi Ho', 'Arjit Singh', 262),
(3, 'With You', 'AP Dhillon', 202),
(4, 'Excuses', 'AP Dhillon', 176);

-- Display all songs
SELECT * FROM Playlist;


-- Task 3: Correct the artist name
UPDATE Playlist
SET artist = 'Arijit Singh'
WHERE id = 2;

-- Verify the update
SELECT * FROM Playlist;


-- Task 4: Delete songs shorter than 120 seconds
DELETE FROM Playlist
WHERE duration < 120;

-- Display remaining songs
SELECT * FROM Playlist;


-- Task 5: Add (Remix) to qualifying songs
UPDATE Playlist
SET song_name = CONCAT(song_name, ' (Remix)')
WHERE artist = 'AP Dhillon'
AND duration > 180;

-- Display final results
SELECT * FROM Playlist;