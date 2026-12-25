-- Which statements take the most time in total?
-- Groups queries with the same text and shows which take the most time in total.
-- Needs: SELECT on system.query

SELECT LEFT(statement_text, 200) AS query_start, COUNT(*) AS runs, COUNT(DISTINCT executed_by) AS users,
       ROUND(SUM(execution_duration_ms) / 1000) AS total_s, ROUND(AVG(execution_duration_ms) / 1000, 1) AS average_s
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 7 DAYS
  AND execution_status = 'FINISHED'
  AND NOT from_result_cache
GROUP BY md5(statement_text), LEFT(statement_text, 200)
ORDER BY total_s DESC
LIMIT 100;
