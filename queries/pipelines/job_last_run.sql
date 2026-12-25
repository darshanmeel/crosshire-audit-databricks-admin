-- When did each job last run?
-- Shows for each job when it last ran, within the last 90 days.
-- Needs: SELECT on system.lakeflow

SELECT j.workspace_id, j.job_id, j.name, j.paused, MAX(r.period_end_time) AS last_run, COUNT(DISTINCT r.run_id) AS runs
FROM (SELECT * FROM system.lakeflow.jobs
      QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1) j
LEFT JOIN system.lakeflow.job_run_timeline r
       ON r.workspace_id = j.workspace_id AND r.job_id = j.job_id AND r.period_start_time >= current_date() - INTERVAL 90 DAYS
WHERE j.delete_time IS NULL
GROUP BY j.workspace_id, j.job_id, j.name, j.paused
ORDER BY last_run NULLS FIRST;
