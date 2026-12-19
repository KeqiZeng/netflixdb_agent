-- Find the seasons belonging to the two highest distinct cumulative
-- weekly view totals within each TV show.
-- Requirements:
--   - Only include WEEKLY records.
--   - Exclude records with NULL views.
--   - Only consider seasons with at least one valid weekly record.
--   - Calculate cumulative views for each season.
--   - Identify seasons by their unique season IDs.
--   - Rank seasons independently within each TV show.
--   - Rank by total_views in descending order.
--   - Assign the same rank to seasons with equal total_views.
--   - Do not skip ranking positions after ties.
--   - Include all seasons belonging to the first two ranks.
--   - Include TV shows with only one eligible season.
--   - Sort the final result by tv_show_id in ascending order.
--   - Break ties by season_rank in ascending order,
--     then by season_id in ascending order.
--   - Output: tv_show_id, title, season_id, season_number, total_views, season_rank
--   - Order sensitive: yes

WITH tv_stats AS (
    SELECT
        t.id AS tv_show_id,
        t.title,
        s.id AS season_id,
        s.season_number,
        SUM(v.views) AS total_views
    FROM tv_show AS t
    JOIN season AS s
        ON t.id = s.tv_show_id
    JOIN view_summary AS v
        ON s.id = v.season_id
        AND v.duration = 'WEEKLY'
    WHERE v.views IS NOT NULL
    GROUP BY t.id, t.title, s.id, s.season_number
    HAVING COUNT(v.season_id) >= 1
),
tv_rank AS (
    SELECT
        *,
        DENSE_RANK() OVER(
            PARTITION BY tv_show_id
            ORDER BY total_views DESC
        ) AS season_rank
    FROM tv_stats
)
SELECT *
FROM tv_rank
WHERE season_rank <= 2
ORDER BY tv_show_id ASC, season_rank ASC, season_id ASC;
