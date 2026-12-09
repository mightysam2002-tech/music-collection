/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- counts the number of albums belonging to each artist
SELECT
    artists.artist_name AS "Artist",
    COUNT(albums.album_id) AS "Number of Albums"
FROM artists
LEFT JOIN albums
    ON artists.artist_id = albums.artist_id
GROUP BY artists.artist_id, artists.artist_name
ORDER BY COUNT(albums.album_id) DESC, artists.artist_name;
