-- List all movies released in 2024. Sort the results by release date in ascending order, breaking ties by ascending movie ID.
-- Requirements:
--   - Output: id, title, release_date
--   - Order sensitive: yes

SELECT id, title, release_date
FROM movie
WHERE release_date >= DATE '2024-01-01' AND release_date < DATE '2024-12-31'
ORDER BY release_date ASC, id ASC;
