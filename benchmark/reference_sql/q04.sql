-- How many movies have a missing release date?

SELECT COUNT(*)
FROM movie
WHERE release_date IS NULL
