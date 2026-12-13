-- TMDB's and TVmaze's own ids of a show, written by every import. When the
-- show's IMDB id stops leading anywhere (IMDB replaced it), the import finds
-- the show by them and moves it to the IMDB id they link now (relinked_base(),
-- includes/importer.php).
ALTER TABLE shows
    ADD COLUMN tmdb_id INT UNSIGNED NULL AFTER imdb_id,
    ADD COLUMN tvmaze_id INT UNSIGNED NULL AFTER tmdb_id;
