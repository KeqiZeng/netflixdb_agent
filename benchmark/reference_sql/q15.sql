-- Q15. Find the top 20 TV shows by cumulative weekly views across all seasons.
-- Requirements:
--   - Join the tv_show, season and view_summary tables.
--   - Only include WEEKLY records.
--   - Exclude records with NULL views.
--   - Return exactly one row per TV show.
--   - Count distinct seasons with valid viewing records.
--   - Count the total number of valid viewing records.
--   - Calculate cumulative views and cumulative hours viewed.
--   - Only include TV shows with at least two distinct seasons
--     that have valid viewing records.
--   - Sort by total_views in descending order. Break tie by tv_show_id in ascending order
--   - Limit the result to 20 rows.
--   - Output: tv_show_id, title, season_count, record_count, total_views, total_hours_viewed
--   - Order sensitive: yes

SELECT
    t.id AS tv_show_id,
    t.title,
    COUNT(DISTINCT s.id) AS season_count,
    COUNT(v.views) AS record_count,
    SUM(v.views) AS total_views,
    SUM(v.hours_viewed) AS total_hours_viewed
FROM tv_show AS t
JOIN season AS s
    ON t.id = s.tv_show_id
JOIN view_summary AS v
    ON s.id = v.season_id
    AND v.duration = 'WEEKLY'
WHERE v.views IS NOT NULL
GROUP BY t.id, t.title
HAVING COUNT(DISTINCT s.season_number) >= 2
ORDER BY total_views DESC, tv_show_id ASC
LIMIT 20;
