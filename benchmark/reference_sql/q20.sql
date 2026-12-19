-- Analyze the weekly viewing trends of the five movies with
-- the highest cumulative weekly views.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views or NULL start_date.
--   - Identify each week by its start_date.
--   - Calculate total views for each movie within each week.
--   - Calculate cumulative views across all eligible weeks per movie.
--   - Select the five movies with the highest total_views.
--   - Break movie selection ties by movie_id in ascending order.
--   - Return all eligible weekly records for the selected movies.
--   - Calculate running_views from the earliest eligible week
--     through the current week for each movie.
--   - Calculate moving_avg_3 using the current record and
--     the two preceding available weekly records.
--   - Use all available records when fewer than three exist.
--   - Consecutive calendar weeks are not required.
--   - Calculate weekly_share_pct as weekly_views divided by
--     total_views multiplied by 100.
--   - Return NULL for weekly_share_pct if total_views is zero.
--   - Round moving_avg_3 and weekly_share_pct to two decimal places.
--   - Sort the final result by total_views in descending order.
--   - Break ties by movie_id in ascending order,
--     then by start_date in ascending order.
--   - Output: movie_id, title, start_date, weekly_views, total_views,
--             running_views, moving_avg_3, weekly_share_pct
--   - Order sensitive: yes

WITH weekly_stats AS (
    SELECT
        m.id AS movie_id,
        m.title,
        v.start_date,
        v.views AS weekly_views,
        SUM(v.views) OVER(
            PARTITION BY movie_id
        ) AS total_views
    FROM movie AS m
    JOIN view_summary AS v
        ON m.id = v.movie_id
        AND v.duration = 'WEEKLY'
    WHERE v.views IS NOT NULL AND v.start_date IS NOT NULL
),
weekly_rank AS (
    SELECT
        movie_id,
        title,
        start_date,
        weekly_views,
        total_views,
        DENSE_RANK() OVER(
            ORDER BY total_views DESC
        ) AS rk
    FROM weekly_stats
)
SELECT
    movie_id,
    title,
    start_date,
    weekly_views,
    total_views,
    SUM(weekly_views) OVER (
        PARTITION BY movie_id
        ORDER BY start_date ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_views,
    ROUND(AVG(weekly_views) OVER (
        PARTITION BY movie_id
        ORDER BY start_date ASC
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS moving_avg_3,
    ROUND(100.0 * weekly_views / NULLIF(total_views, 0), 2) AS weekly_share_pct
FROM weekly_rank
WHERE rk <= 5
ORDER BY total_views DESC, movie_id ASC, start_date ASC;
