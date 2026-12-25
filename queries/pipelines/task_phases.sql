-- How long does each job need to set up, run and clean up?
-- Shows how long each task needs to set up, run and clean up.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, task_key, COUNT(DISTINCT run_id) AS runs, ROUND(AVG(setup_duration_seconds)) AS setup_s,
       ROUND(AVG(execution_duration_seconds)) AS run_s, ROUND(AVG(cleanup_duration_seconds)) AS cleanup_s
FROM system.lakeflow.job_task_run_timeline
WHERE period_start_time >= current_date() - INTERVAL 7 DAYS
  AND result_state IS NOT NULL
GROUP BY workspace_id, job_id, task_key
ORDER BY setup_s DESC;
