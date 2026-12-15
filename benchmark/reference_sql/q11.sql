-- Find the top 20 weekly movie viewing records by number of views.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views.
--   - A movie may appear multiple times.
--   - Sort by views in descending order.
--   - Break ties by view_summary id in ascending order.
--   - Limit the result to 20 rows.
--   - Output: movie_id, title, runtime, start_date, end_date, views, hours_viewed
--   - Order sensitive: yes

SELECT
    m.id AS movie_id,
    m.title,
    m.runtime,
    v.start_date,
    v.end_date,
    v.views,
    v.hours_viewed
FROM movie AS m
INNER JOIN view_summary AS v
    ON m.id = v.movie_id
    AND v.duration = 'WEEKLY'
WHERE v.views IS NOT NULL
ORDER BY v.views DESC, v.id ASC
LIMIT 20;
