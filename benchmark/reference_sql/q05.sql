-- Find all movies whose titles contain the word fragment "dark", regardless of capitalization. Sort by release date descending, placing missing dates last. Break ties by ascending movie ID.
-- Requirements:
--   - Output: id, title, release_date
--   - Order sensitive: yes

SELECT id, title, release_date
FROM movie
WHERE title ILIKE '%dark%'
ORDER BY release_date DESC NULLS LAST, id ASC;
