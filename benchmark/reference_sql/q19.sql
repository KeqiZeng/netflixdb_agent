-- Find the top 20 movie records with the highest positive
-- week-over-week growth in views.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views or NULL start_date.
--   - Calculate total views for each movie within each week.
--   - Identify each week by its start_date.
--   - Compare each movie's weekly views with its previous available week.
--   - Only include records exactly seven days apart.
--   - Exclude records without a previous week.
--   - Exclude records where previous_views is zero.
--   - Calculate growth_pct as the percentage change relative
--     to previous_views.
--   - Only include strictly positive growth rates.
--   - Round growth_pct to two decimal places for display.
--   - Perform filtering and ranking using unrounded growth rates.
--   - Sort by unrounded growth_pct in descending order.
--   - Break ties by movie_id in ascending order,
--     then by start_date in ascending order.
--   - Limit the result to 20 rows.
--   - Output: movie_id, title, start_date, weekly_views, previous_views, growth_pct
--   - Order sensitive: yes

WITH weekly_stats AS (
    SELECT
        m.id AS movie_id,
        m.title,
        v.start_date,
        v.views AS weekly_views
    FROM movie AS m
    JOIN view_summary AS v
        ON m.id = v.movie_id
        AND v.duration = 'WEEKLY'
    WHERE v.views IS NOT NULL AND v.start_date IS NOT NULL
),
prev_stats AS (
    SELECT
        movie_id,
        title,
        start_date,
        weekly_views,
        LAG(weekly_views) OVER(
            PARTITION BY movie_id
            ORDER BY start_date ASC
        ) AS previous_views,
        LAG(start_date) OVER(
            PARTITION BY movie_id
            ORDER BY start_date ASC
        ) AS previous_start_date
    FROM weekly_stats
),
wow_growth AS (
    SELECT
        movie_id,
        title,
        start_date,
        weekly_views,
        previous_views,
        100.0 * (weekly_views - previous_views) / previous_views AS growth_pct
    FROM prev_stats
    WHERE previous_views IS NOT NULL
        AND previous_views <> 0
        AND start_date - previous_start_date = 7
        AND weekly_views > previous_views
)
SELECT
    movie_id,
    title,
    start_date,
    weekly_views,
    previous_views,
    ROUND(growth_pct, 2) AS growth_pct
FROM wow_growth
ORDER BY wow_growth.growth_pct DESC, movie_id ASC
LIMIT 20;
