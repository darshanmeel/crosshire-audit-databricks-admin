-- Which jobs run as somebody other than their creator?
-- Lists the jobs that run as somebody other than their creator.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, name, creator_user_name AS created_by, run_as_user_name AS runs_as
FROM (SELECT * FROM system.lakeflow.jobs
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
  AND creator_user_name <> run_as_user_name
ORDER BY runs_as, name;
