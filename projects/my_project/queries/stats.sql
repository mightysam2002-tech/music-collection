/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */


-- displays the total number of artists in Music Vault
SELECT
    (SELECT COUNT(*) FROM artists) AS "Total Artists",

-- displays the total number of albums in Music Vault
    (SELECT COUNT(*) FROM albums) AS "Total Albums",

-- displays the total number of songs in Music Vault
    (SELECT COUNT(*) FROM songs) AS "Total Songs",

-- displays the average song duration in seconds
    (SELECT ROUND(AVG(duration_seconds), 0) FROM songs) AS "Average Song Length";

