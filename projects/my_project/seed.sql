/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */


-- Adds fictional artists to the Music Vault collection.
INSERT INTO artists (artist_id, artist_name, country) VALUES
    (1, 'Static Veil', 'United States'),
    (2, 'Velvet Funeral', 'United Kingdom'),
    (3, 'Hollow Signal', 'Canada'),
    (4, 'Neon Wraith', 'Germany'),
    (5, 'The Distant Machines', 'United States'),
    (6, 'Pale Ceremony', 'Sweden'),
    (7, 'Glass Cathedral', 'Australia'),
    (8, 'Dead Frequency', 'United Kingdom'),
    (9, 'Crimson Static', 'Japan'),
    (10, 'The Silent Orbit', 'France');

-- Adds fictional albums and connects them to their artists.
INSERT INTO albums (album_id, artist_id, album_title, release_year) VALUES
    (1, 1, 'Beautiful Machinery', 2021),
    (2, 1, 'A World Without Echoes', 2024),
    (3, 2, 'The Last Procession', 2019),
    (4, 2, 'Beneath the Velvet Sky', 2023),
    (5, 3, 'Signal Lost', 2020),
    (6, 4, 'Electric Haunting', 2022),
    (7, 5, 'Machines Dream in Color', 2018),
    (8, 6, 'A Chapel of Shadows', 2025),
    (9, 7, 'Fragments of Heaven', 2021),
    (10, 8, 'Static Hearts', 2023),
    (11, 9, 'Midnight Transmission', 2020),
    (12, 10, 'Somewhere Beyond Sleep', 2024);

-- Adds fictional songs and connects them to their albums.
INSERT INTO songs (song_id, album_id, song_title, track_number, duration_seconds) VALUES
    (1, 1, 'Mechanical Heart', 1, 245),
    (2, 1, 'Perfectly Broken', 2, 218),
    (3, 1, 'The Last Machine', 3, 302),
    (4, 2, 'No Echoes Left', 1, 263),
    (5, 2, 'Weightless', 2, 231),
    (6, 3, 'Procession of Ghosts', 1, 287),
    (7, 3, 'A Thousand Candles', 2, 251),
    (8, 4, 'Velvet Sky', 1, 224),
    (9, 4, 'The Beautiful End', 2, 310),
    (10, 5, 'Signal Lost', 1, 198),
    (11, 5, 'Out of Range', 2, 242),
    (12, 6, 'Electric Haunting', 1, 276),
    (13, 7, 'Dreaming Machines', 1, 305),
    (14, 7, 'Colorless World', 2, 229),
    (15, 8, 'The Chapel Door', 1, 267),
    (16, 9, 'Fragments', 1, 213),
    (17, 10, 'Static Hearts', 1, 248),
    (18, 11, 'Midnight Transmission', 1, 292),
    (19, 12, 'Beyond Sleep', 1, 255),
    (20, 12, 'The Silent Orbit', 2, 321);
