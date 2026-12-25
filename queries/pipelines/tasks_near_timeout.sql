-- Which tasks come close to their time limit?
-- Lists tasks whose longest run used more than 80 percent of the time limit.
-- Needs: SELECT on system.lakeflow

SELECT r.workspace_id, r.job_id, r.task_key, t.timeout_seconds AS limit_s, MAX(r.execution_duration_seconds) AS longest_s,
       ROUND(100 * MAX(r.execution_duration_seconds) / t.timeout_seconds) AS percent_used
FROM system.lakeflow.job_task_run_timeline r
JOIN (SELECT * FROM system.lakeflow.job_tasks
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id, task_key ORDER BY change_time DESC) = 1) t
  ON t.workspace_id = r.workspace_id AND t.job_id = r.job_id AND t.task_key = r.task_key
WHERE r.period_start_time >= current_date() - INTERVAL 30 DAYS
  AND t.timeout_seconds > 0
GROUP BY r.workspace_id, r.job_id, r.task_key, t.timeout_seconds
HAVING MAX(r.execution_duration_seconds) > 0.8 * t.timeout_seconds
ORDER BY percent_used DESC;
