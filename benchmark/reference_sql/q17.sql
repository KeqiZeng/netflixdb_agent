-- Find the three most viewed movies for each available week.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views or NULL start_date.
--   - Identify each week by its start_date.
--   - Calculate total views for each movie within each week.
--   - Assign a unique ranking position within each week.
--   - Rank movies by weekly_views in descending order.
--   - Break ranking ties by movie_id in ascending order.
--   - Return at most three movies per week.
--   - Include weeks with fewer than three eligible movies.
--   - Sort the final result by start_date in ascending order.
--   - Break ties by weekly_rank in ascending order.
--   - Output: start_date, movie_id, title, weekly_views, weekly_rank
--   - Order sensitive: yes

WITH movie_rank AS (
    SELECT
        v.start_date,
        m.id AS movie_id,
        m.title,
        v.views AS weekly_views,
        ROW_NUMBER() OVER(
            PARTITION BY start_date
            ORDER BY v.views DESC, movie_id ASC
        ) AS weekly_rank
    FROM movie AS m
    JOIN view_summary AS v
        ON m.id = v.movie_id
        AND v.duration = 'WEEKLY'
    WHERE v.views IS NOT NULL AND v.start_date IS NOT NULL
)
SELECT *
FROM movie_rank
WHERE weekly_rank <= 3
ORDER BY start_date ASC, weekly_rank ASC;
