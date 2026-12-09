/* search.sql   SEARCH PAGE: rows that match what the visitor typed      (Part 4, Step 9 of the guide)
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection.

   The library version: projects/library_example/queries/search.sql
   Write your SQL below this comment. */

-- searches for albums by album title or artist name
SELECT
    albums.album_id AS id,
    albums.album_title AS "Album",
    artists.artist_name AS "Artist",
    albums.release_year AS "Release Year"
FROM albums
INNER JOIN artists
    ON albums.artist_id = artists.artist_id
WHERE albums.album_title LIKE '%' || :term || '%'
    OR artists.artist_name LIKE '%' || :term || '%'
ORDER BY albums.album_title;