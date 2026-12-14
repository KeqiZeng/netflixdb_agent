-- Find the ten movies with the longest known runtime. Return the runtime in both minutes and hours, rounding hours to two decimal places. Break ties by ascending movie ID.
-- Requirements:
--   - Output: id, title, runtime_minutes, runtime_hours
--   - Order sensitive: yes

SELECT 
    id,
    title,
    runtime AS runtime_minutes,
    ROUND(runtime / 60.0, 2) AS runtime_hours
FROM movie
WHERE runtime IS NOT NULL
ORDER BY runtime DESC, id ASC
LIMIT 10;
