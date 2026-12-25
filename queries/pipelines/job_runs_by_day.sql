-- How many runs per day, and what starts them?
-- Counts the runs per day and what started them.
-- Needs: SELECT on system.lakeflow

SELECT date(period_end_time) AS day, trigger_type, run_type, COUNT(DISTINCT run_id) AS runs
FROM system.lakeflow.job_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 14 DAYS
  AND result_state IS NOT NULL
GROUP BY ALL
ORDER BY day DESC, runs DESC;
