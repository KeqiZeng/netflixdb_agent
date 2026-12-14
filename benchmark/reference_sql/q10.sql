-- Classify movies into four runtime categories: Short (< 60 minutes), Standard (60 to < 120 minutes),
-- Long (120 to < 180 minutes), and Extended (>= 180 minutes). For each non-empty category,
-- calculate the number of movies and its percentage of all movies with known runtimes.
-- Round percentages to two decimal places. Sort by percentage descending, breaking ties alphabetically by category.
-- Requirements:
--   - Output: runtime_category, movie_count, percentage
--   - Order sensitive: yes

SELECT
    CASE
        WHEN runtime < 60 THEN 'Short'
        WHEN runtime >= 60 AND runtime < 120 THEN 'Standard'
        WHEN runtime >= 120 AND runtime < 180 THEN 'Long'
        WHEN runtime >= 180 THEN 'Extended'
    END AS runtime_category,
    COUNT(*) AS movie_count,
    ROUND(100 * COUNT(*) / (SELECT COUNT(runtime) FROM movie), 2) AS percentage
FROM movie
GROUP BY
    CASE
        WHEN runtime < 60 THEN 'Short'
        WHEN runtime >= 60 AND runtime < 120 THEN 'Standard'
        WHEN runtime >= 120 AND runtime < 180 THEN 'Long'
        WHEN runtime >= 180 THEN 'Extended'
    END
HAVING COUNT(*) > 0
ORDER BY percentage DESC, runtime_category ASC;
