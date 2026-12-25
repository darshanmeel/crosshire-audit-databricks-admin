-- Which jobs have no time limit?
-- Lists the jobs without a time limit.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, name, trigger_type, run_as_user_name AS runs_as
FROM (SELECT * FROM system.lakeflow.jobs
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
  AND COALESCE(timeout_seconds, 0) = 0
ORDER BY name;
