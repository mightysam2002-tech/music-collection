# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Music Vault"            # the name at the top of every page
TAGLINE = "A personal collection of artists, albums, and songs."
ICON = "music-note-beamed"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Sam Barnes"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = ""                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "album"
ITEMS = "albums"

BROWSE_TITLE = "All albums"
BROWSE_INTRO = "Explore the albums in the Music Vault collection."

DETAIL_RELATED_TITLE = "Track Listing"
DETAIL_RELATED_EMPTY = "No songs listed for this album yet."

SEARCH_HINT = "Search by album or artist"

REPORT_TITLE = "Albums by Artist"
REPORT_INTRO = "See how many albums are in the collection for each artist."

ADD_TITLE = "Add an Album"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "album_title", "label": "Album Title", "type": "text", "required": True},
    {"name": "artist_id", "label": "Artist", "type": "select",
     "options": "queries/add_options.sql", "required": True},
    {"name": "release_year", "label": "Release Year", "type": "number"},
]
