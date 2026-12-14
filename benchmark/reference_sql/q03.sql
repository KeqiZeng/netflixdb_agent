-- List all distinct, non-empty language or region identifiers recorded in the movie table, sorted alphabetically. Exclude NULL values.

SELECT DISTINCT locale
FROM movie
WHERE locale IS NOT NULL
ORDER BY locale ASC
