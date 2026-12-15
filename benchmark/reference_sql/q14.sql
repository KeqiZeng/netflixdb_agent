-- Calculate the number of seasons and total runtime for each TV show.
-- Requirements:
--   - Include all TV shows, even those without any seasons.
--   - Return 0 for both season_count and total_runtime if no seasons exist.
--   - Return exactly one row per TV show before applying the limit.
--   - Sort by season_count in descending order.
--   - Break ties by total_runtime in descending order and tv_show_id in ascending order.
--   - Limit the result to 20 rows.
--   - Output: tv_show_id, title, season_count, total_runtime
--   - Order sensitive: yes

SELECT
    t.id AS tv_show_id,
    t.title,
    COUNT(s.id) AS season_count,
    SUM(COALESCE(s.runtime, 0)) AS total_runtime
FROM tv_show AS t
LEFT JOIN season AS s
    ON t.id = s.tv_show_id
GROUP BY t.id, t.title
ORDER BY season_count DESC, total_runtime DESC, tv_show_id ASC
LIMIT 20;
