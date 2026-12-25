-- Which jobs needed a retry or a repair?
-- Lists the tasks that needed more than one try in the last 30 days.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, task_key, COUNT(*) AS runs_with_retry, MAX(tries) AS most_tries
FROM (SELECT workspace_id, job_id, job_run_id, task_key, COUNT(DISTINCT run_id) AS tries
      FROM system.lakeflow.job_task_run_timeline
      WHERE period_start_time >= current_date() - INTERVAL 30 DAYS AND result_state IS NOT NULL
      GROUP BY workspace_id, job_id, job_run_id, task_key)
WHERE tries > 1
GROUP BY workspace_id, job_id, task_key
ORDER BY runs_with_retry DESC;
