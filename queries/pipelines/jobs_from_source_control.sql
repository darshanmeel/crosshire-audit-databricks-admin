-- Which jobs are deployed from code, and which were made by hand?
-- Lists the jobs and whether each was deployed from code or made by hand.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, name, creator_user_name AS created_by, COALESCE(deployment.kind, 'by hand') AS deployed_with
FROM (SELECT * FROM system.lakeflow.jobs
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
ORDER BY deployed_with, name;
