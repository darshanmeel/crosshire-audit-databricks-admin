-- What are the most common reasons a run ends?
-- Counts how the runs of the last 30 days ended.
-- Needs: SELECT on system.lakeflow

SELECT termination_code, result_state, COUNT(DISTINCT run_id) AS runs, COUNT(DISTINCT job_id) AS jobs
FROM system.lakeflow.job_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 30 DAYS
  AND result_state IS NOT NULL
GROUP BY termination_code, result_state
ORDER BY runs DESC;
