-- Which runs never started, and why?
-- Lists runs that ended in the same moment they began, with the reason.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, result_state, termination_code, COUNT(DISTINCT run_id) AS runs, MAX(period_end_time) AS last_time
FROM system.lakeflow.job_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 30 DAYS
  AND result_state IS NOT NULL
  AND period_start_time = period_end_time
GROUP BY ALL
ORDER BY runs DESC;
