-- Find the ten movies with the longest known runtime. Return the runtime in both minutes and hours, rounding hours to two decimal places. Break ties by ascending movie ID.

SELECT runtime AS runtime_minutes, ROUND(runtime / 60.0, 2) AS runtime_hours
FROM movie
ORDER BY runtime DESC NULLS LAST, id ASC
LIMIT 10;
