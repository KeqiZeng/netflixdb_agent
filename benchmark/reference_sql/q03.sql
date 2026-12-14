-- List all distinct, non-empty language or region identifiers recorded in the movie table, sorted alphabetically. Exclude NULL values.
-- Requirements:
--   - Output: locale
--   - Order sensitive: yes

SELECT DISTINCT locale
FROM movie
WHERE locale IS NOT NULL AND locale != ''
ORDER BY locale ASC;
