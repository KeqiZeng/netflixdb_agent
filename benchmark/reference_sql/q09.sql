-- Classify movies into four runtime categories: Short (< 60 minutes), Standard (60 to < 120 minutes),
-- Long (120 to < 180 minutes), and Extended (>= 180 minutes). Exclude movies with unknown runtimes.
-- Count the movies in each non-empty category and sort by movie count descending, breaking ties alphabetically by category.
-- Requirements:
--   - Output: runtime_category, movie_count
--   - Order sensitive: yes

SELECT
    CASE
        WHEN runtime < 60 THEN 'Short'
        WHEN runtime >= 60 AND runtime < 120 THEN 'Standard'
        WHEN runtime >= 120 AND runtime < 180 THEN 'Long'
        WHEN runtime >= 180 THEN 'Extended'
    END AS runtime_category,
    COUNT(*) AS movie_count
FROM movie
GROUP BY
    CASE
        WHEN runtime < 60 THEN 'Short'
        WHEN runtime >= 60 AND runtime < 120 THEN 'Standard'
        WHEN runtime >= 120 AND runtime < 180 THEN 'Long'
        WHEN runtime >= 180 THEN 'Extended'
    END
HAVING COUNT(*) > 0
ORDER BY movie_count DESC, runtime_category ASC;
