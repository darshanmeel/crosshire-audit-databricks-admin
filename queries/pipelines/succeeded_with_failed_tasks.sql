-- Which runs say "succeeded" although a task failed?
-- Lists runs that say "succeeded" although the last try of a task failed.
-- Needs: SELECT on system.lakeflow

SELECT r.workspace_id, r.job_id, r.run_id, t.task_key, t.result_state AS task_result, t.period_end_time AS task_ended
FROM system.lakeflow.job_run_timeline r
JOIN (SELECT * FROM system.lakeflow.job_task_run_timeline
      WHERE result_state IS NOT NULL
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_run_id, task_key ORDER BY period_end_time DESC) = 1) t
  ON t.workspace_id = r.workspace_id AND t.job_run_id = r.run_id
WHERE r.period_start_time >= current_date() - INTERVAL 30 DAYS
  AND r.result_state = 'SUCCEEDED'
  AND t.result_state IN ('FAILED', 'ERROR', 'TIMED_OUT')
ORDER BY task_ended DESC;
