-- For each release year, calculate the number of movies and their average runtime in minutes. Exclude movies with missing release dates. Round the average runtime to two decimal places and sort by release year in ascending order.
-- Requirements:
--   - Output: release_year, movie_count, avg_runtime
--   - Order sensitive: yes

SELECT
    EXTRACT(YEAR FROM release_date) AS release_year,
    COUNT(*) AS movie_count,
    ROUND(AVG(runtime), 2) AS avg_runtime
FROM movie
WHERE release_date IS NOT NULL
GROUP BY EXTRACT(YEAR FROM release_date)
ORDER BY release_year ASC;
