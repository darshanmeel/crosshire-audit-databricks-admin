-- Which jobs exist, on what schedule, and are they paused?
-- Lists the jobs with what starts them, and whether they are paused.
-- Needs: SELECT on system.lakeflow

SELECT workspace_id, job_id, name, trigger_type, trigger.schedule.quartz_cron_expression AS schedule,
       trigger.schedule.timezone_id AS time_zone, paused, run_as_user_name AS runs_as
FROM (SELECT * FROM system.lakeflow.jobs
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1)
WHERE delete_time IS NULL
ORDER BY name;
