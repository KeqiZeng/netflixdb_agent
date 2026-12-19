-- Find the top 20 movies whose cumulative weekly views exceed
-- the average cumulative weekly views across all eligible movies.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views.
--   - Only consider movies with at least one valid weekly record.
--   - Calculate cumulative views for each movie.
--   - Calculate the average cumulative views across eligible movies.
--   - Include only movies whose cumulative views strictly exceed
--     the global average.
--   - Calculate the difference between cumulative views and
--     the global average.
--   - Round avg_total_views and views_above_avg to two decimal places.
--   - Perform comparisons and calculations before rounding.
--   - Return exactly one row per eligible movie above the average
--     before applying the limit.
--   - Sort by total_views in descending order.
--   - Break ties by movie_id in ascending order.
--   - Limit the result to 20 rows.
--   - Output: movie_id, title, total_views, avg_total_views, views_above_avg
--   - Order sensitive: yes

WITH movie_stats AS (
    SELECT
        m.id AS movie_id,
        m.title,
        SUM(v.views) AS total_views
    FROM movie AS m
    JOIN view_summary AS v
        ON m.id = v.movie_id
        AND v.duration = 'WEEKLY'
    WHERE v.views IS NOT NULL
    GROUP BY m.id, m.title
    HAVING COUNT(DISTINCT v.id) >= 1
)
SELECT
    movie_id,
    title,
    total_views,
    ROUND(AVG(total_views) OVER (), 2) AS avg_total_views,
    ROUND(total_views - AVG(total_views) OVER (), 2) AS views_above_avg
FROM movie_stats
WHERE total_views > (
    SELECT AVG(total_views)
    FROM movie_stats
)
ORDER BY total_views DESC, movie_id ASC
LIMIT 20;
