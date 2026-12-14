-- Find all release years containing at least 50 movies with recorded release dates.
-- Return the number of movies and the longest runtime in each year.
-- Sort by movie count descending, breaking ties by ascending release year.
-- Requirements:
--   - Output: release_year, movie_count, max_runtime
--   - Order sensitive: yes

SELECT
    EXTRACT(YEAR FROM release_date) AS release_year,
    COUNT(*) AS movie_count,
    MAX(runtime) AS max_runtime
FROM movie
WHERE release_date IS NOT NULL
GROUP BY release_year
HAVING COUNT(*) >= 50
ORDER BY movie_count DESC, release_year ASC;
