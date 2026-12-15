-- Q13. Find all movies that have no weekly viewing records.
-- Requirements:
--   - Include movies with no viewing records at all.
--   - Include movies that only have SEMI_ANNUALLY records.
--   - Implement two solutions using LEFT JOIN and NOT EXISTS.
--   - Verify that both solutions return identical results.
--   - Sort by movie_id in ascending order.
--   - Output: movie_id, title, release_date
--   - Order sensitive: yes

-- Solution 1: LEFT JOIN
SELECT
    m.id AS movie_id,
    m.title,
    m.release_date
FROM movie AS m
LEFT JOIN view_summary AS v
    ON m.id = v.movie_id
    AND v.duration = 'WEEKLY'
WHERE v.id IS NULL
ORDER BY movie_id;

-- Solution 2: NOT EXISTS
SELECT
    m.id AS movie_id,
    m.title,
    m.release_date
FROM movie AS m
WHERE NOT EXISTS (
    SELECT 1
    FROM view_summary AS v
    WHERE m.id = v.movie_id
    AND v.duration = 'WEEKLY'
)
ORDER BY movie_id;
