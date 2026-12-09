/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */


-- displays the selected album with its artist and release year
SELECT
    albums.album_id AS id,
    albums.album_title AS "Album",
    artists.artist_name AS "Artist",
    albums.release_year AS "Release Year"
FROM albums
INNER JOIN artists
    ON albums.artist_id = artists.artist_id
WHERE albums.album_id = :id;

