-- How many movies have a missing release date?
-- Requirements:
--   - Output: missing_release_date_count
--   - Order sensitive: no

SELECT COUNT(*) as missing_release_date_count
FROM movie
WHERE release_date IS NULL;
