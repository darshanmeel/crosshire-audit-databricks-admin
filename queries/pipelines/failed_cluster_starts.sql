-- Which job tasks failed before their code ran?
-- Lists tasks that failed before their code ran, because the compute did not start.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, task_key, termination_code, COUNT(DISTINCT run_id) AS times, MAX(period_end_time) AS last_time
FROM system.lakeflow.job_task_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 30 DAYS
  AND result_state IN ('FAILED', 'ERROR', 'TIMED_OUT')
  AND COALESCE(execution_duration_seconds, 0) = 0
GROUP BY ALL
ORDER BY times DESC;
