-- Find the top 20 movies by cumulative views across all available weekly records.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views.
--   - Return exactly one row per movie.
--   - Calculate total views, average views and the number of valid records.
--   - Round average views to two decimal places.
--   - Sort by total_views in descending order.
--   - Break ties by movie_id in ascending order.
--   - Limit the result to 20 rows.
--   - Output: movie_id, title, runtime, total_views, avg_views, record_count
--   - Order sensitive: yes

SELECT
    m.id AS movie_id,
    m.title,
    m.runtime,
    SUM(v.views) AS total_views,
    ROUND(AVG(v.views), 2) AS avg_views,
    COUNT(v.id) AS record_count
FROM movie AS m
INNER JOIN view_summary AS v
    ON m.id = v.movie_id
    AND v.duration = 'WEEKLY'
WHERE v.views IS NOT NULL
GROUP BY m.id, m.title, m.runtime
ORDER BY total_views DESC, movie_id ASC
LIMIT 20;
