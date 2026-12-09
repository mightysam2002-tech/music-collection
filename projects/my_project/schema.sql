/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */


-- stores the artists in the Music Vault collection
CREATE TABLE artists (
    artist_id INTEGER PRIMARY KEY,
    artist_name TEXT NOT NULL,
    country TEXT NOT NULL
);

-- stores albums and connects each album to its artist
CREATE TABLE albums (
    album_id INTEGER PRIMARY KEY,
    artist_id INTEGER NOT NULL,
    album_title TEXT NOT NULL,
    release_year INTEGER,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

-- stores songs and connects each song to its album
CREATE TABLE songs (
    song_id INTEGER PRIMARY KEY,
    album_id INTEGER NOT NULL,
    song_title TEXT NOT NULL,
    track_number INTEGER NOT NULL,
    duration_seconds INTEGER,
    FOREIGN KEY (album_id) REFERENCES albums(album_id)
);






-- creates a view combining albums with their artist names
CREATE VIEW album_catalog AS
SELECT
    albums.album_id,
    albums.album_title,
    artists.artist_name,
    albums.release_year
FROM albums
INNER JOIN artists
    ON albums.artist_id = artists.artist_id;



-- prevents albums from being added with a future release year
CREATE TRIGGER check_album_release_year
BEFORE INSERT ON albums
FOR EACH ROW
WHEN NEW.release_year > CAST(strftime('%Y', 'now') AS INTEGER)
BEGIN
    SELECT RAISE(ABORT, 'Release year cannot be in the future');
END;

