-- Calculate the minimum, maximum, average, and population standard deviation of movie runtimes in minutes. Round the average and standard deviation to two decimal places.
-- Requirements:
--   - Output: min_runtime, max_runtime, avg_runtime, stddev_runtime
--   - Order sensitive: no

SELECT
    MIN(runtime) AS min_runtime,
    MAX(runtime) AS max_runtime,
    ROUND(AVG(runtime), 2) AS avg_runtime,
    ROUND(STDDEV_POP(runtime), 2) AS stddev_runtime
FROM movie;
